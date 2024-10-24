From: "ForgottenBeast" <ForgottenBeast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Thu, 24 Oct 2024 07:01:24 +0000
Message-ID: <345996.rc1814385411@nixpkgs.nixlore.dev>
In-Reply-To: <345996.rc1785245368@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.rc1785245368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1814385411
X-GitHub-Login: ForgottenBeast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +  src = pkgs.fetchFromGitHub {
> +    owner = "mikeperry-tor";
> +    repo = pname;
> +    rev = "c3961ac40ca0bce67f79bc76021f5817730033b8";
> +    sha256 = "sha256-y5WwDLn2asYcA5hTl++UVeH5KZ8VRP4sMIjRv9y7GVE=";
> +  };
> +  propagatedBuildInputs = with vgpkgs; [

@Frontear I'm interested in suggestions regarding the issue with older python 2.7 and related libraries as it seems to be the last pending item
