From: "pabloaul" <pabloaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsec-bin: 150-90c -> 150-91a
Date: Sun, 12 Nov 2023 21:11:16 +0000
Message-ID: <266745.rc1390483395@nixpkgs.nixlore.dev>
In-Reply-To: <266745.rc1390457497@nixpkgs.nixlore.dev>
References: <266745@nixpkgs.nixlore.dev> <266745.rc1390457497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266745#discussion_r1390483395
X-GitHub-Login: pabloaul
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

I was encouraged to remove options from the all-packages.nix file to reduce clutter in it.
Is there any reason why one would want to stick on older ffmpeg_3/ffmpeg_4?
