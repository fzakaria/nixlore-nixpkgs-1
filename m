From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspass-client: init at 0.9.0
Date: Sat, 04 Jul 2026 10:47:03 +0000
Message-ID: <389505.rc3523011423@nixpkgs.nixlore.dev>
In-Reply-To: <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
References: <389505@nixpkgs.nixlore.dev> <389505.patch.d6b8e3d03bda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389505#discussion_r3523011423
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lesspass-client/package.nix b/pkgs/by-name/le/lesspass-client/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  OPENSSL_LIB_DIR = "${lib.getLib openssl}/lib";
> +  OPENSSL_DIR = "${lib.getDev openssl}";
> +
> +  meta = {
> +    description = "LessPass API client library and CLI written in Rust";
> +    homepage = "https://gitlab.com/ogarcia/lesspass-client";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
