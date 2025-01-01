From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hiddify-app: 2.5.7-unstable-2024-11-18 -> 2.5.7-unstable-2025-01-06
Date: Wed, 01 Jan 2025 05:27:08 +0000
Message-ID: <369740.rc1900325306@nixpkgs.nixlore.dev>
In-Reply-To: <369740.rc1900304883@nixpkgs.nixlore.dev>
References: <369740@nixpkgs.nixlore.dev> <369740.rc1900304883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369740#discussion_r1900325306
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
> @@ -11,41 +11,41 @@
> [...]
> -    hash = "sha256-P04A14lFfgvl0kkxMsNXNaHnwfJ3AWkhrfI7VMESGHc=";
> -    fetchSubmodules = true;
> +  metaCommon = {
> +    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc";
> +    license = with lib.licenses; [
> +      unfree
> +      gpl3Only
> +    ];

Sorry, I was unclear: Explain it in a code comment. It's not clear when looking at the code.
