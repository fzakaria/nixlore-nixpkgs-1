From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 12:52:19 +0000
Message-ID: <411842.rc2113881583@nixpkgs.nixlore.dev>
In-Reply-To: <411842.rc2113434618@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.rc2113434618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2113881583
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download3.ebz.epson.net/dsc/f/03/00/15/64/77/6f825c323a9f4b8429e3f9f0f4e9c50b1b15f583/epson-inkjet-printer-201310w-${finalAttrs.version}-1.src.rpm";
> +    hash = "sha256-596qMon5KmMHe7mh+ykdpWeazJOCGA6HmmtvdGheRmA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rpmextract
> +    autoreconfHook

no, they are not needed for anything. thx for pointing
