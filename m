From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conda-build: init at 25.5.0
Date: Wed, 09 Jul 2025 20:52:01 +0000
Message-ID: <423544.rc2195949525@nixpkgs.nixlore.dev>
In-Reply-To: <423544.patch.9f5a48abda79@nixpkgs.nixlore.dev>
References: <423544@nixpkgs.nixlore.dev> <423544.patch.9f5a48abda79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423544#discussion_r2195949525
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/evalidate/default.nix b/pkgs/development/python-modules/evalidate/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-2WsvLHbzwHBRyrGCU6eGPl4psAlu8Ko4hRSFr5C+upw=";
> +  };
> +
> +  build-system = [ hatchling ];
> +
> +  meta = {
> +    description = "Safe and fast evaluation of untrusted user-supplied python expressions";
> +    homepage = "https://github.com/yaroslaff/evalidate";

Add changelog:
```suggestion
    homepage = "https://github.com/yaroslaff/evalidate";
    changelog = "https://github.com/yaroslaff/evalidate/releases/tag/${src.tag}";
```
