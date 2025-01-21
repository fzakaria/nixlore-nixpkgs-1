From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epsonscan2: 6.7.70.0 -> 6.7.70.0-01-2025, pin boost, minor refactor
Date: Tue, 21 Jan 2025 16:19:08 +0000
Message-ID: <375409.rc1924018984@nixpkgs.nixlore.dev>
In-Reply-To: <375409.rc1923073635@nixpkgs.nixlore.dev>
References: <375409@nixpkgs.nixlore.dev> <375409.rc1923073635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375409#discussion_r1924018984
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epsonscan2/package.nix b/pkgs/by-name/ep/epsonscan2/package.nix
> @@ -25,13 +25,17 @@
> [...]
>    pname = "epsonscan2";
>    description = "Epson Scan 2 scanner driver for many modern Epson scanners and multifunction printers";
> -  version = "6.7.70.0";
> +  # Epson updates projects without changing their version numbers.
> +  # There can be multiple different packages identified by the same
> +  #version, so we also tag them with the month and year shown in
> +  # the Epson download page.
> +  version = "6.7.70.0-01-2025";

Epson displays the version as `Ver. 6.7.70.0(01-2025)`, so I opted for MM-YYYY. I don't really care one way or the other, so it's up to you.
