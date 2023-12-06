From: "mgdelacroix" <mgdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Wed, 06 Dec 2023 08:23:33 +0000
Message-ID: <271503.rc1416906983@nixpkgs.nixlore.dev>
In-Reply-To: <271503.rc1416484332@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.rc1416484332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1416906983
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit/package.nix b/pkgs/by-name/li/livekit/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-3KRES/2mGO6b1ZZEGx29Yu5wgEG4NOJ7/J0xPvQiNWk=";
> +  };
> +
> +  vendorHash = "sha256-5wByIkMs3321u4/2vPpsZ/L5zlcgrZo0b+NjeMR1RWE=";
> +
> +  subPackages = [ "cmd/server" ];
> +
> +  postInstall = "mv $out/bin/server $out/bin/livekit-server";

Updated! PTAL. Is there any place where these kind of code conventions are documented?
