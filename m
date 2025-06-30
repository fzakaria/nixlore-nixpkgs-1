From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Mon, 30 Jun 2025 17:53:15 +0000
Message-ID: <421299.rc2175605960@nixpkgs.nixlore.dev>
In-Reply-To: <421299.patch.d3480017f679@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev> <421299.patch.d3480017f679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#discussion_r2175605960
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule rec {
> +  pname = "explo";
> +  version = "0.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "LumePart";
> +    repo = "Explo";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
