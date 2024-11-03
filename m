From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clps2c-compiler: init at 1.0.1
Date: Sun, 03 Nov 2024 11:59:04 +0000
Message-ID: <339716.rc1826965831@nixpkgs.nixlore.dev>
In-Reply-To: <339716.patch.1c182502bfd3@nixpkgs.nixlore.dev>
References: <339716@nixpkgs.nixlore.dev> <339716.patch.1c182502bfd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339716#discussion_r1826965831
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clps2c-compiler/package.nix b/pkgs/by-name/cl/clps2c-compiler/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +      name = "keystone";
> +      inherit owner;
> +      repo = "keystone";
> +      rev = keystone-rev;
> +      sha256 = keystone-sha256;
> +    }
> +  );
> +  keystone-override = pkgs.keystone.overrideAttrs (old: {

```suggestion
  keystone-override = keystone.overrideAttrs (old: {
```
