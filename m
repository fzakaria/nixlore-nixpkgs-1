From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Tue, 11 Feb 2025 20:13:22 +0000
Message-ID: <381219.rc1951531140@nixpkgs.nixlore.dev>
In-Reply-To: <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1951531140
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

I expect the website will be updated for 1.5, if it’s not there in a few days we can ask on the mailing list what the plans are. (I haven’t seen an announcement there yet, so I suppose the release is still in progress.) I would keep the metadata pointing at the website as long as it’s up to date, I think the xiph.org domain carries a bit more weight than a GitHub repository.
