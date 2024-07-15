From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shoutrrr: init at 0.8.0
Date: Mon, 15 Jul 2024 20:49:35 +0000
Message-ID: <327445.rc1678377148@nixpkgs.nixlore.dev>
In-Reply-To: <327445.patch.ec62c958b51f@nixpkgs.nixlore.dev>
References: <327445@nixpkgs.nixlore.dev> <327445.patch.ec62c958b51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327445#discussion_r1678377148
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shoutrrr/package.nix b/pkgs/by-name/sh/shoutrrr/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-DGyFo2oRZ39r1awqh5AXjOL2VShABarFbOMIcEXlWq4=";
> +  };
> +
> +  vendorHash = "sha256-+LDA3Q6OSxHwKYoO5gtNUryB9EbLe2jJtUbLXnA2Lug=";
> +
> +  meta = {
> +    description = "Notification library";

```suggestion
    description = "Notification library for gophers and their furry friends";
```
