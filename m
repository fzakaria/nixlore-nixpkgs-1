From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sly: init at 0.4.0
Date: Thu, 31 Oct 2024 09:54:24 +0000
Message-ID: <347183.rc1824176957@nixpkgs.nixlore.dev>
In-Reply-To: <347183.patch.cff9234310a7@nixpkgs.nixlore.dev>
References: <347183@nixpkgs.nixlore.dev> <347183.patch.cff9234310a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347183#discussion_r1824176957
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sly/package.nix b/pkgs/by-name/sl/sly/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    hash = "sha256-P7LhhXQQDRsDQ8bZgfvWazLRMYVGhFhMTD41fgs718g=";
> +  };
> +in
> +flutter.buildFlutterApplication {
> +  pname = "sly";
> +  inherit version src;
> +
> +  desktopItems = [

Why don't we use this https://github.com/kra-mo/sly/blob/main/packaging/linux/page.kramo.Sly.desktop?
