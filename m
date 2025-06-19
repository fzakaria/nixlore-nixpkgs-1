From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-cli: init at 1.0.23
Date: Thu, 19 Jun 2025 10:25:01 +0000
Message-ID: <417959.rc2156670071@nixpkgs.nixlore.dev>
In-Reply-To: <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
References: <417959@nixpkgs.nixlore.dev> <417959.patch.78e1b5423b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2156670071
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-cli/package.nix b/pkgs/by-name/fo/foxglove-cli/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  modRoot = "foxglove";
> +
> +  doCheck = false;

Particular reason for that? Are the unit-tests completely broken in the sandbox?

Specific tests can be excluded using https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests
