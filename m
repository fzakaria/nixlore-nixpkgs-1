From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballista: init at 0.12.0
Date: Thu, 16 Jul 2026 15:38:00 +0000
Message-ID: <304612.rc3596853446@nixpkgs.nixlore.dev>
In-Reply-To: <304612.patch.ccc9e65a70f6@nixpkgs.nixlore.dev>
References: <304612@nixpkgs.nixlore.dev> <304612.patch.ccc9e65a70f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304612#discussion_r3596853446
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/ballista/package.nix b/pkgs/by-name/ba/ballista/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    hash = "sha256-5mAU9EuQ4sIBLW3DAdPAYc0BEqL/pevaQwjVE0sfEfw=";
> +  };
> +
> +  cargoHash = "sha256-/glrPWSsMXtnfC6NNzL7DgWrc9AKDnpYUFIoDXUUoWw=";
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };

The latest version has a Cargo.lock committed, so you can omit this.
