From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Wed, 27 Mar 2024 11:15:01 +0000
Message-ID: <295646.rc1540913155@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.609376b08479@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.609376b08479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1540913155
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    export HOME="$(pwd)/check-phase"
> +  '';
> +
> +  disabledTests = [ "test_expand_extensions" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Missing `meta.mainProgram`.
