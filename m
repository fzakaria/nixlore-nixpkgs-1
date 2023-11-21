From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hdrop: init at 0.2.4
Date: Tue, 21 Nov 2023 22:29:51 +0000
Message-ID: <267356.rc1401286755@nixpkgs.nixlore.dev>
In-Reply-To: <267356.r1743257059@nixpkgs.nixlore.dev>
References: <267356@nixpkgs.nixlore.dev> <267356.r1743257059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267356#discussion_r1401286755
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "hdrop";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Schweber";
> +    repo = "hdrop";
> +    rev = "9c29164";
> +    sha256 = "sha256-aUL6mZ061rZBah8+/m5Guw23O7YeNK+FZY2obkVTk1I=";

```suggestion
    hash = "sha256-aUL6mZ061rZBah8+/m5Guw23O7YeNK+FZY2obkVTk1I=";
```
