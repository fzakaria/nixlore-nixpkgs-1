From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Tue, 24 Feb 2026 20:04:06 +0000
Message-ID: <379864.rc2849287918@nixpkgs.nixlore.dev>
In-Reply-To: <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev> <379864.patch.7247c01979b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#discussion_r2849287918
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix

```suggestion
  # with nixpkgs binary paths.
  # When updating the package, check very carefully if new dependencies
  # were added in docopts.sh and add them below accordingly.
```
