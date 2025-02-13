From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Thu, 13 Feb 2025 18:20:25 +0000
Message-ID: <381219.rc1955015918@nixpkgs.nixlore.dev>
In-Reply-To: <381219.rc1951531140@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.rc1951531140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1955015918
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -1,62 +1,74 @@
> [...]
> +  versionCheckProgramArg = "--version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
>      homepage = "https://xiph.org/flac/";
>      description = "Library and tools for encoding and decoding the FLAC lossless audio file format";
> -    changelog = "https://xiph.org/flac/changelog.html";

Okay, sure, I’m fine with the new version.
