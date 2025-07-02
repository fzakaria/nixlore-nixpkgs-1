From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Wed, 02 Jul 2025 23:33:21 +0000
Message-ID: <421740.rc2181152370@nixpkgs.nixlore.dev>
In-Reply-To: <421740.rc2181035448@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev> <421740.rc2181035448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#discussion_r2181152370
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
> @@ -0,0 +1,165 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.gnome.org/GNOME/libxml2";
> +    description = "XML parsing library for C";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ jtojnar ];

Done, I added myself as a maintainer for the old one
