From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 06:49:35 +0000
Message-ID: <422311.rc2184554313@nixpkgs.nixlore.dev>
In-Reply-To: <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev> <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#discussion_r2184554313
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "c99sh";
> +  version = "unstable-2024-02-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "RhysU";
> +    repo = "c99sh";
> +    rev = "f01d549c38878561d27bd1112ed49ccf7211a85c";
> +    sha256 = "sha256-jnmShHhkJ4eusyXH7CMr1mwboXnkn+zjCn2E3q/XXy4=";

```suggestion
    hash = "sha256-jnmShHhkJ4eusyXH7CMr1mwboXnkn+zjCn2E3q/XXy4=";
```
