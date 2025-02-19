From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] h5glance: init at 0.9
Date: Wed, 19 Feb 2025 15:06:29 +0000
Message-ID: <383403.rc1961856109@nixpkgs.nixlore.dev>
In-Reply-To: <383403.patch.9ffaad9af2ca@nixpkgs.nixlore.dev>
References: <383403@nixpkgs.nixlore.dev> <383403.patch.9ffaad9af2ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383403#discussion_r1961856109
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asserts/default.nix b/pkgs/development/python-modules/asserts/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "asserts";
> +  version = "0.13.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "srittau";
> +    repo = "python-asserts";
> +    rev = "v${version}";

tag
