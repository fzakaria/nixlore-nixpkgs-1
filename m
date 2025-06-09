From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_crosswords:_0.3.12_=E2=86=92_0.3.15?=
Date: Mon, 09 Jun 2025 18:43:48 +0000
Message-ID: <415376.rc2136266770@nixpkgs.nixlore.dev>
In-Reply-To: <415376.patch.636a92342bdf@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev> <415376.patch.636a92342bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376#discussion_r2136266770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
> @@ -15,17 +16,18 @@
> [...]
>      repo = "crosswords";
>      rev = version;
> -    hash = "sha256-3RL2LJdIHmDAjXaxqsE0n5UQMsuBJWEMoyAEoSBemR0=";
> +    hash = "sha256-KcHcTjPoQNA5TBXnKgudjBTV/0JbeVMJ09XVAL7SizI=";
>    };
>  
>    nativeBuildInputs = [
> +    cmake

Really? How did you fail without it?
