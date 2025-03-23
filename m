From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apriltag: init at v3.4.3
Date: Sun, 23 Mar 2025 17:08:48 +0000
Message-ID: <392308.rc2009168402@nixpkgs.nixlore.dev>
In-Reply-To: <392308.rc2009072667@nixpkgs.nixlore.dev>
References: <392308@nixpkgs.nixlore.dev> <392308.rc2009072667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392308#discussion_r2009168402
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  buildInputs = [ opencv4WithGtk ];
> +
> +  propagatedBuildInputs = [ python3.pkgs.numpy ];

Seems to run correctly even without the numpy and propagatedBuildInputs
