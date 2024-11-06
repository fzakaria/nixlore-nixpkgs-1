From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwe-client-cli: 0.3.2 -> 0.3.3
Date: Wed, 06 Nov 2024 19:11:18 +0000
Message-ID: <339629.rc1831577577@nixpkgs.nixlore.dev>
In-Reply-To: <339629.patch.09c082cffeb5@nixpkgs.nixlore.dev>
References: <339629@nixpkgs.nixlore.dev> <339629.patch.09c082cffeb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339629#discussion_r1831577577
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
> @@ -9,20 +9,20 @@
> [...]
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      glib
>      dbus
>      openssl_3
>    ];
> -  cargoHash = "sha256-VgbNwqDVcORWJB5QjH39gZZtW1n2Me9FxVUhb4vIg1A=";
> +  cargoHash = "sha256-TqaS5zdYHYjHtf4NXX8TRlGlDogn9w6TntaATCNFxS4=";

```suggestion
  cargoHash = "sha256-iQ8b5+VNU89RiO4t4rI9ULwFv6KS71oVycHT7BeF8jQ=";
```
