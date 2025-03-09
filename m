From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-ui: init at 3.14.29
Date: Sun, 09 Mar 2025 13:55:36 +0000
Message-ID: <388384.rc1986329970@nixpkgs.nixlore.dev>
In-Reply-To: <388384.patch.353a322c9d22@nixpkgs.nixlore.dev>
References: <388384@nixpkgs.nixlore.dev> <388384.patch.353a322c9d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388384#discussion_r1986329970
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +buildNpmPackage {
> +  pname = "ivpn-ui";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "ivpn";
> +    repo = "desktop-app";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
