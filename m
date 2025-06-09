From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_crosswords:_0.3.12_=E2=86=92_0.3.15?=
Date: Mon, 09 Jun 2025 20:27:59 +0000
Message-ID: <415376.rc2136452198@nixpkgs.nixlore.dev>
In-Reply-To: <415376.rc2136266770@nixpkgs.nixlore.dev>
References: <415376@nixpkgs.nixlore.dev> <415376.rc2136266770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415376#discussion_r2136452198
X-GitHub-Login: l0b0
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

Yep, that was a red herring. The main issue is that libipuz needs an update as well. I've added that, but it looks like it has changed enough to require some more build fixes.
