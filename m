From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added ory oathkeeper
Date: Fri, 05 Jul 2024 07:38:15 +0000
Message-ID: <324509.rc1666447549@nixpkgs.nixlore.dev>
In-Reply-To: <324509.patch.56295005ef2d@nixpkgs.nixlore.dev>
References: <324509@nixpkgs.nixlore.dev> <324509.patch.56295005ef2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324509#discussion_r1666447549
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule {
> +  inherit pname version commit;
> +
> +  src = fetchFromGitHub {
> +    owner = "ory";
> +    repo = "oathkeeper";
> +    rev = "v${version}";
> +    sha256 = "sha256-Y5bowCFR9S70ko0vNCwZnhOIKKGdqgcDEBEtZisKEig=";

```suggestion
    hash = "sha256-Y5bowCFR9S70ko0vNCwZnhOIKKGdqgcDEBEtZisKEig=";
```
