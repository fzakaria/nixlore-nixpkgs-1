From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 07:51:16 +0000
Message-ID: <356882.rc1846031864@nixpkgs.nixlore.dev>
In-Reply-To: <356882.patch.3f66e7e71cf7@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev> <356882.patch.3f66e7e71cf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1846031864
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comicapi/default.nix b/pkgs/development/python-modules/comicapi/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "comictagger";
> +    repo = "comicapi";
> +    rev = "2bf8332114e49add0bbc0fd3d85bdbba02de3d1a";
> +    hash = "sha256-Cd3ILy/4PqWUj1Uu9of9gCpdVp2R6CXjPOuSXgrB894=";
> +  };
> +
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];

this hook is added by default, there shouldn't be any reason to add it afaik
