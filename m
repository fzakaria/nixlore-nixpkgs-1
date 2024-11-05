From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-expr: init at 1.1.3
Date: Tue, 05 Nov 2024 15:11:32 +0000
Message-ID: <353548.rc1829530470@nixpkgs.nixlore.dev>
In-Reply-To: <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
References: <353548@nixpkgs.nixlore.dev> <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353548#discussion_r1829530470
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argo-expr/package.nix b/pkgs/by-name/ar/argo-expr/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "argo-expr";
> +  version = "1.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "blacha";
> +    repo = "argo-expr";
> +    rev = "v${version}";
> +    sha256 = "sha256-XQnPFzT3PRmKeAQXLzBE5R2VvXotzxmsq+u9u5iE1QA=";

```suggestion
    hash = "sha256-XQnPFzT3PRmKeAQXLzBE5R2VvXotzxmsq+u9u5iE1QA=";
```
