From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: 6.9.0 -> 7.0.0
Date: Fri, 12 Jan 2024 23:53:42 +0000
Message-ID: <280594.rc1451036207@nixpkgs.nixlore.dev>
In-Reply-To: <280594.rc1451023848@nixpkgs.nixlore.dev>
References: <280594@nixpkgs.nixlore.dev> <280594.rc1451023848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280594#discussion_r1451036207
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -3,38 +3,29 @@
> [...]
>      repo = "git-ps-rs";
>      rev = version;
> -    hash = "sha256-D6613T87jLEur8WXHed2cSKVafKVfgGWap/z/UBe31U=";
> +    hash = "sha256-HPHFjYfug642NXeNmv50UzsdOAlDR9F/MtgYnzwiZP8=";
>    };
>  
>    cargoLock = {
>      lockFile = ./Cargo.lock;

Removed lockfile thanks!
