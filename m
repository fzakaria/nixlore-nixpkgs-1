From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] photini: init at 2024.2.1
Date: Sun, 14 Apr 2024 21:21:14 +0000
Message-ID: <300749.rc1564932021@nixpkgs.nixlore.dev>
In-Reply-To: <300749.rc1548585565@nixpkgs.nixlore.dev>
References: <300749@nixpkgs.nixlore.dev> <300749.rc1548585565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300749#discussion_r1564932021
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "jim-easterbrook";
> +    repo = "Photini";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-CYuMMySCQ2d0aVqfXHcRjXnH5H59bPtueCKqjso7QmU=";
> +  };
> +  pyproject = true;

Moved it up to pname and version, as the nixpkgs manual also does it that way
