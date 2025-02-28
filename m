From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] emilua: 0.10.1 -> 0.11.1, update plugins
Date: Fri, 28 Feb 2025 23:47:47 +0000
Message-ID: <385926.rc1976125009@nixpkgs.nixlore.dev>
In-Reply-To: <385926.patch.5189fc147bed@nixpkgs.nixlore.dev>
References: <385926@nixpkgs.nixlore.dev> <385926.patch.5189fc147bed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385926#discussion_r1976125009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
> @@ -51,13 +51,13 @@ in
> [...]
>  
>    src = fetchFromGitLab {
>      owner = "emilua";
>      repo = "emilua";
> -    rev = "v${self.version}";
> -    hash = "sha256-D6XKXik9nWQ6t6EF6dLbRGB60iFbPUM8/H8iFAz1QlE=";
> +    hash = "sha256-Kl2atD3ejPSbwk9ByQrZrqBrHT4Wk+3AY3tvRC3jOCI=";
> +    tag = "v${self.version}";

```suggestion
    tag = "v${self.version}";
    hash = "sha256-Kl2atD3ejPSbwk9ByQrZrqBrHT4Wk+3AY3tvRC3jOCI=";
```
