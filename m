From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vacuum-go: init at 0.10.0
Date: Mon, 10 Jun 2024 15:30:30 +0000
Message-ID: <317713.rc1633450168@nixpkgs.nixlore.dev>
In-Reply-To: <317713.patch.7f470209e87c@nixpkgs.nixlore.dev>
References: <317713@nixpkgs.nixlore.dev> <317713.patch.7f470209e87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317713#discussion_r1633450168
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vacuum-go/package.nix b/pkgs/by-name/va/vacuum-go/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "vacuum-go";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "daveshanley";
> +    repo = "vacuum";
> +    # using rev because by version gives: 'the given path has multiple possibilities' error
> +    rev = "4a996f877ef6738c0615d0c81b9f19dfeb248ee8";

Does `rev = "refs/tags/v${version}";` work?
