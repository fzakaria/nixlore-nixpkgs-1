From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavalcade: init at 0.8
Date: Sun, 04 Aug 2024 21:17:54 +0000
Message-ID: <330067.rc1703398196@nixpkgs.nixlore.dev>
In-Reply-To: <330067.patch.f1e0916d3008@nixpkgs.nixlore.dev>
References: <330067@nixpkgs.nixlore.dev> <330067.patch.f1e0916d3008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330067#discussion_r1703398196
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavalcade/package.nix b/pkgs/by-name/ca/cavalcade/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Cavalcade";
> +      type = "Application";
> +      exec = "cavalcade";
> +      icon = fetchurl {
> +        url = "https://raw.githubusercontent.com/worron/cavalcade/devel/desktop/cavalcade.svg";

I assume `devel` is not a stable target and may break the hash. Please fix the url with a commit id instead
