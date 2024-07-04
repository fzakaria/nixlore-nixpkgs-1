From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: Update hash
Date: Thu, 04 Jul 2024 04:52:16 +0000
Message-ID: <324403.rc1665116730@nixpkgs.nixlore.dev>
In-Reply-To: <324403.patch.6e291fc33062@nixpkgs.nixlore.dev>
References: <324403@nixpkgs.nixlore.dev> <324403.patch.6e291fc33062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324403#discussion_r1665116730
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -407,7 +407,7 @@ self: super: {
>        name = "git-annex-${super.git-annex.version}-src";
>        url = "git://git-annex.branchable.com/";
>        rev = "refs/tags/" + super.git-annex.version;
> -      sha256 = "sha256-adV7I1P0O/dqH1rEyf3c2Vp4GSiiHReJyqnkSOYQGT0=";
> +      sha256 = "sha256-D/lvNe2pa1vZvMEsVV4SuwPAJd2Aer0yA3bRae6j3jQ=";

```suggestion
      hash = "sha256-D/lvNe2pa1vZvMEsVV4SuwPAJd2Aer0yA3bRae6j3jQ=";
```
