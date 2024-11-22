From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrord: init at 3.125.0
Date: Fri, 22 Nov 2024 09:42:04 +0000
Message-ID: <349722.rc1853632863@nixpkgs.nixlore.dev>
In-Reply-To: <349722.patch.f9b403d5d350@nixpkgs.nixlore.dev>
References: <349722@nixpkgs.nixlore.dev> <349722.patch.f9b403d5d350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349722#discussion_r1853632863
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mirrord/package.nix b/pkgs/by-name/mi/mirrord/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Run local processes in the context of Kubernetes environment";
> +    homepage = "https://mirrord.dev/";
> +    license = lib.licenses.mit;
> +    platforms = builtins.attrNames manifest.assets;
> +    maintainers = with lib.maintainers; [ aaronjheng ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

It shouldn't be *that* difficult to build from source, right?
https://github.com/metalbear-co/mirrord
https://github.com/metalbear-co/mirrord/blob/main/CONTRIBUTING.md
