From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Sun, 08 Dec 2024 09:18:06 +0000
Message-ID: <287593.rc1874716902@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.445d7f2f8252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1874716902
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +let
> +  pname = "autobrr";
> +  version = "1.52.0";
> +  src = fetchFromGitHub {
> +    owner = "autobrr";
> +    repo = "autobrr";
> +    rev = "v${version}";

Nit: see #355973

```suggestion
    tag = "v${version}";
```
