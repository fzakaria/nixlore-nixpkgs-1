From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add promptfont
Date: Sat, 12 Dec 2026 12:04:07 +0000
Message-ID: <601281.rc4898411336@nixpkgs.nixlore.dev>
In-Reply-To: <601281.patch.c47833930c0e@nixpkgs.nixlore.dev>
References: <601281@nixpkgs.nixlore.dev> <601281.patch.c47833930c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601281#discussion_r4898411336
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212120407.yWC_xab13aGIcR7qgKzVC3C6-s5FJ4FuVq5ezPYAKnk@z>

> diff --git a/pkgs/by-name/pr/promptfont/package.nix b/pkgs/by-name/pr/promptfont/package.nix
> @@ -0,0 +1,69 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchzip,

```suggestion
  fetchFromCodeberg,
```
