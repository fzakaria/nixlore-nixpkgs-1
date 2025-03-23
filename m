From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: drop copumpkin from maintainers
Date: Sun, 23 Mar 2025 12:15:57 +0000
Message-ID: <392354.rc2009098279@nixpkgs.nixlore.dev>
In-Reply-To: <392354.patch.02b79838afe1@nixpkgs.nixlore.dev>
References: <392354@nixpkgs.nixlore.dev> <392354.patch.02b79838afe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392354#discussion_r2009098279
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
> @@ -292,6 +292,6 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    maintainers = [ lib.maintainers.copumpkin ];
> +    maintainers = [ ];

```suggestion
    maintainers = lib.teams.darwin.members;
```
