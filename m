From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payme: init at 1.2.0
Date: Sat, 02 Mar 2024 18:15:18 +0000
Message-ID: <292826.rc1510015380@nixpkgs.nixlore.dev>
In-Reply-To: <292826.patch.b2d752834550@nixpkgs.nixlore.dev>
References: <292826@nixpkgs.nixlore.dev> <292826.patch.b2d752834550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292826#discussion_r1510015380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "payme";
> +  version = "v1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jovandeginste";
> +    repo = pname;

```suggestion
    repo = "payme";
```

Do not parameterize `pname`.
