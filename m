From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 06:50:54 +0000
Message-ID: <365681.rc1887986284@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.a78b932d8a0a@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.a78b932d8a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887986284
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/precisely/default.nix b/pkgs/development/python-modules/precisely/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pname = "precisely";
> +  version = "0.1.9";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mwilliamson";
> +    repo = "python-precisely";
> +    rev = version;

```suggestion
    tag = version;
```
