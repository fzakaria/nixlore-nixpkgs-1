From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carl: init at 0.3.1
Date: Fri, 27 Dec 2024 16:56:21 +0000
Message-ID: <368115.rc1898621434@nixpkgs.nixlore.dev>
In-Reply-To: <368115.rc1897464036@nixpkgs.nixlore.dev>
References: <368115@nixpkgs.nixlore.dev> <368115.rc1897464036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368115#discussion_r1898621434
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/carl/package.nix b/pkgs/by-name/ca/carl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "b1rger";
> +    repo = "carl";
> +    rev = "v${version}";
> +    hash = "sha256-+l11eP+1qKrWbZhyUJgQ8FgQ+2rncx778F5RPzCfvV4=";
> +  };
> +
> +  doCheck = false;

Seems like some kind of nix issue. I cloned and ran the test on latest master and v0.3.1 and all ran successfully.
