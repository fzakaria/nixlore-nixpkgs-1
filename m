From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrord: init at 3.125.0
Date: Sun, 24 Nov 2024 01:51:51 +0000
Message-ID: <349722.rc1855327187@nixpkgs.nixlore.dev>
In-Reply-To: <349722.rc1853632863@nixpkgs.nixlore.dev>
References: <349722@nixpkgs.nixlore.dev> <349722.rc1853632863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349722#discussion_r1855327187
X-GitHub-Login: aaronjheng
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

I'm not sure. Just want to push forward #310241. I hope to try building from source in the future.
