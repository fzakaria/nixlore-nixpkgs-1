From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero_7: 7.0.0-beta.51+7c5600913 -> 7.0.0-beta.58+2665090aa
Date: Wed, 14 Feb 2024 01:05:44 +0000
Message-ID: <288503.rc1488771379@nixpkgs.nixlore.dev>
In-Reply-To: <288503.patch.80f7b25bf7c7@nixpkgs.nixlore.dev>
References: <288503@nixpkgs.nixlore.dev> <288503.patch.80f7b25bf7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288503#discussion_r1488771379
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero/zotero_7.nix b/pkgs/applications/office/zotero/zotero_7.nix
> @@ -44,11 +44,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "zotero";
> -  version = "7.0.0-beta";
> +  version = "7.0.0-beta.58%2B2665090aa";

```suggestion
  version = "7.0.0-beta.58+2665090aa";
```
