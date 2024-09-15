From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.obspy: 1.2.2 -> 1.4.1
Date: Sun, 15 Sep 2024 08:40:08 +0000
Message-ID: <341905.rc1759996490@nixpkgs.nixlore.dev>
In-Reply-To: <341905.patch.7294205acdc0@nixpkgs.nixlore.dev>
References: <341905@nixpkgs.nixlore.dev> <341905.patch.7294205acdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341905#discussion_r1759996490
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
> @@ -39,10 +47,11 @@ buildPythonPackage rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Python framework for seismological observatories";
>      homepage = "https://www.obspy.org";
> -    license = licenses.lgpl3;
> -    maintainers = [ maintainers.ametrine ];
> +    changelog = "https://github.com/obspy/obspy/releases/tag/${version}";
> +    license = lib.licenses.lgpl3;

```suggestion
    license = lib.licenses.lgpl3Only;
```
besides this, lgtm
