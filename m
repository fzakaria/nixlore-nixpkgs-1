From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: run using @r-ryantm
Date: Tue, 31 Dec 2024 07:13:49 +0000
Message-ID: <364758.c2566194117@nixpkgs.nixlore.dev>
In-Reply-To: <364758@nixpkgs.nixlore.dev>
References: <364758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364758#issuecomment-2566194117
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://nixpkgs-update-logs.nix-community.org/vimPluginsUpdater/2024-12-30.log
```
Received ExitFailure 1 when running
Raw command: git commit -am "vimPluginsUpdater: 0.1 -> 0.1"
Standard output:

On branch auto-update/vimPluginsUpdater
nothing to commit, working tree clean
```
Seems the bot fails if the update has already been committed. I'll need to fix this in nixpkgs-update.
