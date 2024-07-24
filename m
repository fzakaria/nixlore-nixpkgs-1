From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Wed, 24 Jul 2024 02:35:40 +0000
Message-ID: <290008.rc1689031307@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1689031307
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengfw/package.nix b/pkgs/by-name/op/opengfw/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "opengfw";
> +    rev = "v${version}";
> +    hash = "sha256-kmbG6l5CtZGM/zpvl2pukq5xsOIy28RDyb4sHBsoyOw=";
> +  };
> +
> +  meta = {
> +    mainProgram = "OpenGFW";
> +    description = "A flexible, easy-to-use, open source implementation of GFW on Linux";

```suggestion
    description = "Flexible, easy-to-use, open source implementation of GFW on Linux";
```
