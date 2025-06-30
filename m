From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kurve: init at 0.4.0
Date: Mon, 30 Jun 2025 23:09:35 +0000
Message-ID: <421352.rc2176123842@nixpkgs.nixlore.dev>
In-Reply-To: <421352@nixpkgs.nixlore.dev>
References: <421352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421352#discussion_r2176123842
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kurva/package.nix b/pkgs/by-name/ku/kurva/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kurva";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "luisbocanegra";
> +    repo = "kurva";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
