From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demucs-cpp: init at 0.0.4-alpha
Date: Wed, 13 Nov 2024 14:37:04 +0000
Message-ID: <355508.rc1840439850@nixpkgs.nixlore.dev>
In-Reply-To: <355508.patch.475ef358c517@nixpkgs.nixlore.dev>
References: <355508@nixpkgs.nixlore.dev> <355508.patch.475ef358c517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355508#discussion_r1840439850
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/demucs-cpp/package.nix b/pkgs/by-name/de/demucs-cpp/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-STbD2bJnMhcglkNKzExZbteFbmT1lDnfnhJPuV3TgAk=";
> +  };
> +
> +  buildInputs = [ blas ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  installPhase = ''

I'm not sure on this point, but could the `installPhase` be skipped completely if a prefix were passed as a configuration flag?
