From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Mon, 22 Jan 2024 00:10:43 +0000
Message-ID: <277945.rc1461230048@nixpkgs.nixlore.dev>
In-Reply-To: <277945.rc1461224912@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev> <277945.rc1461224912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#discussion_r1461230048
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    tre
> +    zlib
> +  ];
> +
> +  meta = with lib; {
> +    description = "A digital forensics tool for extracting information from file systems";
> +    longDescription = ''
> +      bulk_extractor is a C++ program that scans a disk image, a file, or a directory of files and extracts useful information without parsing the file system or file system structures. The results are stored in feature files that can be easily inspected, parsed, or processed with automated tools.

@AndersonTorres I used newlines. Can you check if now it is better?
