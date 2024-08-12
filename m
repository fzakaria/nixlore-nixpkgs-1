From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-fhs: init
Date: Mon, 12 Aug 2024 08:08:55 +0000
Message-ID: <334032.rc1713326216@nixpkgs.nixlore.dev>
In-Reply-To: <334032.patch.5cb089de9543@nixpkgs.nixlore.dev>
References: <334032@nixpkgs.nixlore.dev> <334032.patch.5cb089de9543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334032#discussion_r1713326216
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-fhs/package.nix b/pkgs/by-name/ne/neovim-fhs/package.nix
> @@ -0,0 +1,11 @@
> +{ buildFHSEnv, writeShellScript, neovim}:

isn't this wrong formating?
seems like:
```Nix
{ buildFHSEnv
    , writeShllScript
    , neovim
}:
```
is closer to correct formating.
