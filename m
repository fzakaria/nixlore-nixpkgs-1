From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbtuifm: init at 0.5.8
Date: Mon, 22 Apr 2024 22:26:31 +0000
Message-ID: <305495.rc1575418786@nixpkgs.nixlore.dev>
In-Reply-To: <305495.patch.9e5f017ecc2c@nixpkgs.nixlore.dev>
References: <305495@nixpkgs.nixlore.dev> <305495.patch.9e5f017ecc2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305495#discussion_r1575418786
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbtuifm/package.nix b/pkgs/by-name/ad/adbtuifm/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-TK93O9XwMrsrQT3EG0969HYMtYkK0a4PzG9FSTqHxAY=";
> +  };
> +  vendorHash = "sha256-voVoowjM90OGWXF4REEevO8XEzT7azRYiDay4bnGBks=";
> +  buildInputs = [
> +    android-tools
> +  ];
> +  meta = with lib; {
> +    description = "adbtuifm is a TUI-based file manager for the Android Debug Bridge, to make transfers between the device and client easier";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> Not start with the package name.
> 
>     More generally, it should not refer to the package name.
> 

> Be short, just one sentence.
