From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect_2: init at 2.3.9
Date: Wed, 13 Nov 2024 20:30:02 +0000
Message-ID: <350777.rc1841120096@nixpkgs.nixlore.dev>
In-Reply-To: <350777.patch.7d3f352bb5b1@nixpkgs.nixlore.dev>
References: <350777@nixpkgs.nixlore.dev> <350777.patch.7d3f352bb5b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350777#discussion_r1841120096
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19271,4 +19275,5 @@ with pkgs;
>    cantata = callPackage ../by-name/ca/cantata/package.nix {
>      ffmpeg = ffmpeg_6;
>    };
> +

Newline added unintentionally?
