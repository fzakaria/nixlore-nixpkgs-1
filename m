From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] persepolis: 3.2.0 -> 4.0.1
Date: Tue, 05 Mar 2024 15:57:46 +0000
Message-ID: <292837.rc1513080216@nixpkgs.nixlore.dev>
In-Reply-To: <292837.rc1510478460@nixpkgs.nixlore.dev>
References: <292837@nixpkgs.nixlore.dev> <292837.rc1510478460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292837#discussion_r1513080216
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/persepolis/default.nix b/pkgs/tools/networking/persepolis/default.nix
> @@ -18,33 +18,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "persepolisdm";
>      repo = "persepolis";
> -    rev = version;
> -    sha256 = "1rh7q432ynbysapsd075nif975ync71icpb71x2mb4j8jx1vzs45";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-2S6s/tWhI9RBFA26jkwxYTGeaok8S8zv/bY+Zr8TOak=";

Ah yes, makes sense. Done!
