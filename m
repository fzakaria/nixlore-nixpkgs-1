From: "FireSquid6" <FireSquid6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotcopy: init at 0.2.14
Date: Wed, 06 Mar 2024 01:35:34 +0000
Message-ID: <293622.rc1513700760@nixpkgs.nixlore.dev>
In-Reply-To: <293622.rc1513697094@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev> <293622.rc1513697094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622#discussion_r1513700760
X-GitHub-Login: FireSquid6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotcopy/package.nix b/pkgs/by-name/do/dotcopy/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +  vendorSha256 = null;
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "A linux dotfile manager";
> +    homepage = "https://dotcopy.firesquid.co";

it won't be in a few days so I figured I'd go ahead and set it up so I didn't have to waste someone's time with another PR
