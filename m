From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-mcp-server init at 0.1.0
Date: Wed, 25 Jun 2025 21:10:57 +0000
Message-ID: <420036.rc2167641594@nixpkgs.nixlore.dev>
In-Reply-To: <420036.patch.888063577c3f@nixpkgs.nixlore.dev>
References: <420036@nixpkgs.nixlore.dev> <420036.patch.888063577c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420036#discussion_r2167641594
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +buildGoModule rec {
> +  pname = "terraform-mcp-server";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = "terraform-mcp-server";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
