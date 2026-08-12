From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Wed, 12 Aug 2026 07:47:16 +0000
Message-ID: <417565.rc3764522639@nixpkgs.nixlore.dev>
In-Reply-To: <417565.rc3753698856@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev> <417565.rc3753698856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r3764522639
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-toolbox/package.nix b/pkgs/by-name/mc/mcp-toolbox/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  postPatch = "rm -rf docs";
> +
> +  vendorHash =
> +    if stdenv.isDarwin then
> +      "sha256-bmcsbWsrMLTPGNRNok56o98O6xyWfHI/RrNfLrg3EHE="
> +    else

yes, did that in the latest commit.
