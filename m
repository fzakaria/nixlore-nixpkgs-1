From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-information: remove, due to beeing merged into
Date: Mon, 10 Mar 2025 14:39:41 +0000
Message-ID: <388511.rc1987435623@nixpkgs.nixlore.dev>
In-Reply-To: <388511.patch.1abcf19cfe70@nixpkgs.nixlore.dev>
References: <388511@nixpkgs.nixlore.dev> <388511.patch.1abcf19cfe70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388511#discussion_r1987435623
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -259,6 +259,7 @@ mapAliases {
>    cargo-deps = throw "cargo-deps has been removed as the repository is deleted"; # Added 2024-04-09
>    cargo-espflash = espflash;
>    cargo-kcov = throw "'cargo-kcov' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
> +  cargo-information = throw "'cargo-information' has been removed due to beeing merged upstream into 'cargo'"; # Added 2025-03-09

```suggestion
  cargo-information = throw "'cargo-information' has been removed due to being merged upstream into 'cargo'"; # Added 2025-03-09
```
