From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-alloydb-auth-proxy: init at 1.11.3
Date: Thu, 21 Nov 2024 18:36:21 +0000
Message-ID: <357420.rc1852666080@nixpkgs.nixlore.dev>
In-Reply-To: <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
References: <357420@nixpkgs.nixlore.dev> <357420.patch.93382b5e83e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357420#discussion_r1852666080
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkFlags = [
> +    "-short"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A utility for connecting securely to your AlloyDB instances";

See pkgs/README.md
```suggestion
    description = "Utility for connecting securely to your AlloyDB instances";
```
