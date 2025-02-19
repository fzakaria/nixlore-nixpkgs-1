From: "jaroslavpesek" <jaroslavpesek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfds: init at 0.5.0
Date: Wed, 19 Feb 2025 09:53:18 +0000
Message-ID: <383140.rc1961336455@nixpkgs.nixlore.dev>
In-Reply-To: <383140.patch.3daceab3ef04@nixpkgs.nixlore.dev>
References: <383140@nixpkgs.nixlore.dev> <383140.patch.3daceab3ef04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383140#discussion_r1961336455
X-GitHub-Login: jaroslavpesek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfds/package.nix b/pkgs/by-name/li/libfds/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Components for parsing and processing IPFIX Messages";
> +    homepage = "https://github.com/CESNET/libfds";
> +    changelog = "https://github.com/CESNET/libfds/releases/tag/v${version}";

i added changelog link
