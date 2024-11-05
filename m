From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayosd: 0-unstable-2024-04-15 -> 0.1.0
Date: Tue, 05 Nov 2024 04:04:03 +0000
Message-ID: <353591.rc1828695280@nixpkgs.nixlore.dev>
In-Reply-To: <353591.patch.a10bcc549a61@nixpkgs.nixlore.dev>
References: <353591@nixpkgs.nixlore.dev> <353591.patch.a10bcc549a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353591#discussion_r1828695280
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayosd/package.nix b/pkgs/by-name/sw/swayosd/package.nix
> @@ -1,38 +1,38 @@
> [...]
> +  version = "v0.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "ErikReider";
>      repo = "SwayOSD";
> -    rev = "11271760052c4a4a4057f2d287944d74e8fbdb58";
> -    hash = "sha256-qOxnl2J+Ivx/TIqodv3a8nP0JQsYoKIrhqnbD9IxU8g=";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
