From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 06:51:12 +0000
Message-ID: <365681.rc1887986485@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.60a5a610fdee@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.60a5a610fdee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887986485
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempman/default.nix b/pkgs/development/python-modules/tempman/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "tempman";
> +  version = "0.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "mwilliamson";
> +    repo = "python-tempman";
> +    rev = version;

```suggestion
    tag = version;
```
