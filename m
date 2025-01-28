From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Tue, 28 Jan 2025 21:12:52 +0000
Message-ID: <368911.rc1932864811@nixpkgs.nixlore.dev>
In-Reply-To: <368911.patch.ab0038400600@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.patch.ab0038400600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r1932864811
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
> @@ -1,29 +1,42 @@
> [...]
> +
> +  buildInputs = [
> +    ArchiveZip
> +    CompressRawLzma
> +    IOCompress
> +    IOCompressBrotli
> +    UnicodeLineBreak
> +  ];

Shouldn't these be propagated?
