From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] bazel_6: fix CLang 16 Werror-s on darwin
Date: Sun, 03 Dec 2023 16:30:37 +0000
Message-ID: <271162.c1837531841@nixpkgs.nixlore.dev>
In-Reply-To: <271162@nixpkgs.nixlore.dev>
References: <271162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271162#issuecomment-1837531841
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging because I don't think it hurts to backport this, but confirming also that this doesn't seem like enough to fix the actual issue on 23.11.

If you do have a proper fix later on, feel free to ping me for review/merge since I have a bit of context now :)
