From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsec-bin: 150-90c -> 150-91a
Date: Mon, 13 Nov 2023 10:23:15 +0000
Message-ID: <266745.rc1390917960@nixpkgs.nixlore.dev>
In-Reply-To: <266745.rc1390457497@nixpkgs.nixlore.dev>
References: <266745@nixpkgs.nixlore.dev> <266745.rc1390457497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266745#discussion_r1390917960
X-GitHub-Login: Atemu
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

Yes, let's get implementation details out of all-packages. This also aids with https://github.com/NixOS/rfcs/pull/140.
