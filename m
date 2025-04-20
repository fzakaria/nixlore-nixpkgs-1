From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-slice: init at 1.4.2
Date: Sun, 20 Apr 2025 02:18:55 +0000
Message-ID: <399375.rc2051617639@nixpkgs.nixlore.dev>
In-Reply-To: <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
References: <399375@nixpkgs.nixlore.dev> <399375.patch.aad059a6f6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399375#discussion_r2051617639
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-slice/package.nix b/pkgs/by-name/ku/kubectl-slice/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-C9YxMP9MCKJXh3wQ1JoilpzI3nIH3LnsTeVPMzri5h8=";
> +  };
> +
> +  vendorHash = "sha256-Lly8gGLkpBAT+h1TJNkt39b5CCrn7xuVqrOjl7RWX7w=";
> +
> +  meta = with lib; {

remove with lib; as it increases eval times.
