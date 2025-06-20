From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delsum: init at 1.0.0
Date: Fri, 20 Jun 2025 16:31:44 +0000
Message-ID: <418463.rc2159347077@nixpkgs.nixlore.dev>
In-Reply-To: <418463.rc2159333995@nixpkgs.nixlore.dev>
References: <418463@nixpkgs.nixlore.dev> <418463.rc2159333995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418463#discussion_r2159347077
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delsum/package.nix b/pkgs/by-name/de/delsum/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "8051Enthusiast";
> +    repo = "delsum";
> +    rev = "v${version}";
> +    hash = "sha256-trCH2LIC3hjm3MMEoVGO2AY33eYTfn4N2mm2rOfUwt4=";
> +  };
> +
> +  useFetchCargoVendor = true;

I'm not too knowledgeable about how packaging Rust applications works in nixpkgs, for lack of knowing better this was carried over unchanged from the package I based this one on (which also didn't have an explanation with it).
