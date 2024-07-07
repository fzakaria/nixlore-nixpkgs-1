From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbolt: init at 1.3.8
Date: Sun, 07 Jul 2024 07:43:42 +0000
Message-ID: <288326.rc1667630087@nixpkgs.nixlore.dev>
In-Reply-To: <288326.patch.e0138931b959@nixpkgs.nixlore.dev>
References: <288326@nixpkgs.nixlore.dev> <288326.patch.e0138931b959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288326#discussion_r1667630087
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbolt/package.nix b/pkgs/by-name/bb/bbolt/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  subPackages = [ "cmd/bbolt" ];
> +
> +  vendorHash = "sha256-QZcNDGFmEDWivIxGcgM8K4DjpETJmhWpNT7oDlfV2pc=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/etcd-io/${pname}";

```suggestion
    description = "Embedded key/value database for Go";
    homepage = "https://github.com/etcd-io/bbolt";
```
