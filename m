From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: init at 0.10.10
Date: Thu, 26 Jun 2025 23:22:45 +0000
Message-ID: <419845.rc2170247840@nixpkgs.nixlore.dev>
In-Reply-To: <419845.patch.89e05d6c71d0@nixpkgs.nixlore.dev>
References: <419845@nixpkgs.nixlore.dev> <419845.patch.89e05d6c71d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419845#discussion_r2170247840
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iw/iw4x-launcher/package.nix b/pkgs/by-name/iw/iw4x-launcher/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  cargoHash = "sha256-nAqT4lkn9H9Yh87Ud+GtRAwgoFbAZNhJtWq2GgrcFbk=";
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  meta = {
> +    description = "Official launcher for the IW4x mod";
> +    longDescription = "IW4x allows you to relive Call of Duty: Modern Warfare 2 (2009) in a secure environment with expanded modding capabilites";
> +    homepage = "https://iw4x.dev";

```suggestion
    homepage = "https://iw4x.dev";
    downloadPage = "https://github.com/iw4x/launcher";
```
