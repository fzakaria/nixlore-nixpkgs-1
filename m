From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmuxPlugins.pass: bump, add license, adopt
Date: Sat, 22 Feb 2025 09:49:39 +0000
Message-ID: <383689.rc1966484388@nixpkgs.nixlore.dev>
In-Reply-To: <383689.patch.1c1c49dcd172@nixpkgs.nixlore.dev>
References: <383689@nixpkgs.nixlore.dev> <383689.patch.1c1c49dcd172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383689#discussion_r1966484388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -483,7 +483,8 @@ in rec {
>      meta = with lib; {

```suggestion
    meta = {
```
