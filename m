From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hidviz: Init at 0.2
Date: Fri, 12 Apr 2024 23:01:22 +0000
Message-ID: <303695.rc1563318166@nixpkgs.nixlore.dev>
In-Reply-To: <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
References: <303695@nixpkgs.nixlore.dev> <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303695#discussion_r1563318166
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidviz/package.nix b/pkgs/by-name/hi/hidviz/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "hidviz";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-9crHFYVNNxJjwJojwqB8qdAGyr1Ieux9qC3m3rpIJw0=";
> +  };
> +
> +  dontWrapQtApps = true;

Is there a particular reason it's intended to be unwrapped?

This should be fine and not block merge either way though
