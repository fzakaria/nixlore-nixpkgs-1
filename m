From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotcopy: init at 0.2.14
Date: Wed, 06 Mar 2024 01:30:51 +0000
Message-ID: <293622.rc1513698066@nixpkgs.nixlore.dev>
In-Reply-To: <293622.patch.c256028cafa8@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev> <293622.patch.c256028cafa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622#discussion_r1513698066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotcopy/package.nix b/pkgs/by-name/do/dotcopy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorSha256 = null;
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A linux dotfile manager";
> +    homepage = "https://dotcopy.firesquid.co";
> +    license = licenses.gpl3;

gpl3Plus or gpl3Only?
