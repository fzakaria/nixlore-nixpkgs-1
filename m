From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eduvpn-client: init at 4.2.0
Date: Sat, 06 Jan 2024 10:29:58 +0000
Message-ID: <278995.rc1443686580@nixpkgs.nixlore.dev>
In-Reply-To: <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
References: <278995@nixpkgs.nixlore.dev> <278995.patch.5c2ae43a0639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278995#discussion_r1443686580
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    };
> +  };
> +in python3Packages.buildPythonApplication rec {
> +  pname = "eduvpn-client";
> +  version = "4.2.0";
> +  src = fetchurl {
> +    url = "https://github.com/eduvpn/python-eduvpn-client/releases/download/4.2.0/python-eduvpn-client-4.2.0.tar.xz";
> +    sha256 = "sha256-W5z0ykrwWANZmW+lQt6m+BmYPI0cutsamx8V2JrpeHA=";

same nits here
