From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeInitrdNG: fixup `contents` documentation
Date: Tue, 10 Sep 2024 23:00:44 +0000
Message-ID: <341082.rc1752911137@nixpkgs.nixlore.dev>
In-Reply-To: <341082.patch.c7bb47aac18f@nixpkgs.nixlore.dev>
References: <341082@nixpkgs.nixlore.dev> <341082.patch.c7bb47aac18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341082#discussion_r1752911137
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -37,9 +37,9 @@ in
>  , extension ? _compressorMeta.extension or
>      (throw "Unrecognised compressor ${_compressorName}, please specify filename extension")
>  
> -# List of { object = path_or_derivation; symlink = "/path"; }
> +# List of { source = path_or_derivation; target = "/path"; }

Source of truth:

https://github.com/NixOS/nixpkgs/blob/8c8f28fa429c6b3d2f0259cee0160135aadcec91/pkgs/build-support/kernel/make-initrd-ng/src/main.rs#L39-L44

Could also mention the `dlopen` config as well.
