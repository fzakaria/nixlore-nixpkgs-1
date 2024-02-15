From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-applibrary: unstable-2024-01-03 -> 0-unstable-2024-02-09
Date: Thu, 15 Feb 2024 08:37:59 +0000
Message-ID: <288987.rc1490617970@nixpkgs.nixlore.dev>
In-Reply-To: <288987.patch.5a21d7cac504@nixpkgs.nixlore.dev>
References: <288987@nixpkgs.nixlore.dev> <288987.patch.5a21d7cac504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288987#discussion_r1490617970
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
> @@ -1,43 +1,52 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
>      repo = pname;
> -    rev = "889cb6078c05cdf3eb94f19f64db552fa2be32dc";
> -    hash = "sha256-qLAFSHA7YdOWr7ZmLCkQ+aGWb2schANfgdD2BxsrvaE=";
> +    rev = "e214e9867876c96b24568d8a45aaca2936269d9b";
> +    sha256 = "sha256-fZxDRktiHHmj7X3e5VyJJMO081auOpSMSsBnJdhhtR8=";

from hash to sha256 ? is this because its automated ?
