From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: init at version 0.21.0
Date: Fri, 07 Mar 2025 07:19:58 +0000
Message-ID: <385824.rc1984571031@nixpkgs.nixlore.dev>
In-Reply-To: <385824.rc1976465080@nixpkgs.nixlore.dev>
References: <385824@nixpkgs.nixlore.dev> <385824.rc1976465080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385824#discussion_r1984571031
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  dependencies = [
> +    sphinx
> +    libclang
> +  ];
> +

I haven't fully noted it as TODO but I noted why patch is present. Now it is prefixed with `TODO` and explicitly states that it should be removed with version bump.
