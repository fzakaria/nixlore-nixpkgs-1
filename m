From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sun, 29 Oct 2023 11:27:11 +0000
Message-ID: <263744.c1784074440@nixpkgs.nixlore.dev>
In-Reply-To: <263744@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#issuecomment-1784074440
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how about something like this for the config comment?
```
# This option lets NixOS know which release established the stateful data [on the system]
# (such as versioned databases, files, and their paths), and lets future releases stay compatible [with it].
# It is strongly recommended to leave this unchanged, changing this may result in data loss.
# Read the documentation [link to description?] if you're considering changing this.
```
