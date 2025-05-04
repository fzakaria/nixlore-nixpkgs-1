From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sabyenc: drop
Date: Sun, 04 May 2025 06:55:26 +0000
Message-ID: <404013.rc2072536655@nixpkgs.nixlore.dev>
In-Reply-To: <404013.patch.708091ebe04d@nixpkgs.nixlore.dev>
References: <404013@nixpkgs.nixlore.dev> <404013.patch.708091ebe04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404013#discussion_r2072536655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -686,6 +686,7 @@ mapAliases ({
>    ruff-lsp = throw "ruff-lsp has been deprecated, use `ruff server` instead"; # added 2025-04-21
>    runway-python = throw "SDK has been deprecated and was archived by upstream"; # added 2023-05-03
>    safe = throw "safe has been removed, it was unmaintained sinced October 2019"; # added 2024-07-28
> +  sabyenc = throw "sabyenc has been removed, due tono updates sinced June 2019 and being superseded by sabyenc3"; # added 2025-05-03

```suggestion
  sabyenc = throw "sabyenc has been removed, due to no updates since June 2019 and being superseded by sabyenc3"; # added 2025-05-03
```
