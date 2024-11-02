From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kimai, nixos/kimai: init at 2.24.0
Date: Sat, 02 Nov 2024 22:31:40 +0000
Message-ID: <353187.rc1826864835@nixpkgs.nixlore.dev>
In-Reply-To: <353187.rc1826792213@nixpkgs.nixlore.dev>
References: <353187@nixpkgs.nixlore.dev> <353187.rc1826792213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353187#discussion_r1826864835
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  '';
> +
> +  passthru.tests = {
> +    kimai = nixosTests.kimai;
> +  }
> +
> +  meta = {
> +    description = "A web-based multi-user time-tracking application";

Fixed as suggested.
