From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4_4.1.1
Date: Fri, 11 Apr 2025 22:07:44 +0000
Message-ID: <397794.rc2040352753@nixpkgs.nixlore.dev>
In-Reply-To: <397794.rc2040274071@nixpkgs.nixlore.dev>
References: <397794@nixpkgs.nixlore.dev> <397794.rc2040274071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397794#discussion_r2040352753
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "gz-cmake";
> +  version = "4.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-cmake";
> +    tag = "gz-cmake4_4.1.1";
> +    sha256 = "sha256-BWgRm+3UW65Cu7TqXtFFG05JlYF52dbpAsIE8aDnJM0=";

not in this case. Look: the Repository is called `gz-cmake`. The number in `gz-cmake4` calls the major release and the number after the `_` the subversion. What you could do is: `"gz-cmake${version}"` and call the version `version = "4_4.1.1";` I had a few things in mind when I set it up this way, so I expect that these considerations will be incorporated into your suggestions for improvement. What I see here is that they are trying to push through a concept by hook or by crook, which in this case is not flexible enough.
