From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: init at 1.7.0
Date: Mon, 11 Nov 2024 18:44:19 +0000
Message-ID: <354645.rc1837069747@nixpkgs.nixlore.dev>
In-Reply-To: <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
References: <354645@nixpkgs.nixlore.dev> <354645.patch.a2d3ae028622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354645#discussion_r1837069747
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    hash = "sha256-AZCsboUv4muKOw5El2Hw5O1cvAgD3JhBppacrQCJT2k=";
> +  };
> +
> +  cargoHash = "sha256-0yO1+OAkXje/ir8i8URVhIcW8gwXleYx+XL1U4bjtXk=";
> +
> +  patches = [
> +    ./objdump.patch
> +    (substituteAll {

I would prefer `replaceVars` here.
