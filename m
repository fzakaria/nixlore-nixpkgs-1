From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osc-cli: init at 1.11.0
Date: Thu, 22 Feb 2024 21:31:41 +0000
Message-ID: <290058.rc1499959641@nixpkgs.nixlore.dev>
In-Reply-To: <290058.rc1499876289@nixpkgs.nixlore.dev>
References: <290058@nixpkgs.nixlore.dev> <290058.rc1499876289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290058#discussion_r1499959641
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osc-cli/package.nix b/pkgs/by-name/os/osc-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    bandit

My bad, I stuck with what `nix-init` generated. I cleaned these by only keeping the libraries listed in `Requires-Dist`.
