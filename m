From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] toolhive: init at 0.0.47
Date: Fri, 27 Jun 2025 04:34:09 +0000
Message-ID: <420384.rc2170754321@nixpkgs.nixlore.dev>
In-Reply-To: <420384.patch.00cc60953c18@nixpkgs.nixlore.dev>
References: <420384@nixpkgs.nixlore.dev> <420384.patch.00cc60953c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420384#discussion_r2170754321
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +buildGo124Module rec {
> +  pname = "toolhive";
> +  version = "0.0.47";
> +
> +  src = fetchFromGitHub {
> +    owner = "stacklok";
> +    repo = "toolhive";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
