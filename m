From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hfsutils: init at 3.2.6
Date: Tue, 21 Jan 2025 17:23:19 +0000
Message-ID: <357145.rc1924117482@nixpkgs.nixlore.dev>
In-Reply-To: <357145.rc1904114560@nixpkgs.nixlore.dev>
References: <357145@nixpkgs.nixlore.dev> <357145.rc1904114560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357145#discussion_r1924117482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hf/hfsutils/package.nix b/pkgs/by-name/hf/hfsutils/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchTarball {
> +    url = "https://ftp.osuosl.org/pub/clfs/conglomeration/hfsutils/hfsutils-3.2.6.tar.gz";
> +    sha256 = "1pv3sw8jhsd1k2bkyy2r3b3mhiijwaa7jyvmaiw50s7dja2wa9qv";
> +  };
> +
> +  preInstall = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/man/man1"

Yep, excatly. $out must be without spaces but generally you are right
