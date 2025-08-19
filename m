From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libkrun-efi: init at 1.15.1, krunkit: init at 1.0.0 (Supersedes #416870)
Date: Tue, 19 Aug 2025 04:08:20 +0000
Message-ID: <417062.rc2284007732@nixpkgs.nixlore.dev>
In-Reply-To: <417062.rc2283841799@nixpkgs.nixlore.dev>
References: <417062@nixpkgs.nixlore.dev> <417062.rc2283841799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417062#discussion_r2284007732
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krunkit/package.nix b/pkgs/by-name/kr/krunkit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    description = "Launch configurable virtual machines with libkrun";
> +    homepage = "https://github.com/containers/krunkit";
> +    license = lib.licenses.asl20;
> +    platforms = [ "aarch64-darwin" ];
> +    maintainers = with lib.maintainers; [ quinneden ];
> +  };
> +
> +  passthru.updateScript = nix-update-script { };

If we're defaulting to `withGpu = true` should the test be `false`?
