From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsec-bin: 150-90c -> 150-91a
Date: Sun, 12 Nov 2023 18:14:25 +0000
Message-ID: <266745.rc1390457497@nixpkgs.nixlore.dev>
In-Reply-To: <266745.patch.2166416e4e19@nixpkgs.nixlore.dev>
References: <266745@nixpkgs.nixlore.dev> <266745.patch.2166416e4e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266745#discussion_r1390457497
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34603,9 +34603,7 @@ with pkgs;
>      enableDbusUi = false;
>    };
>  
> -  parsec-bin = callPackage ../applications/misc/parsec/bin.nix {
> -    ffmpeg = ffmpeg_4;

It may make sense to just update this override to `ffmpeg_5`, since the binary does support multiple ffmpeg versions and doesn't seem to want 5 explicitly.
