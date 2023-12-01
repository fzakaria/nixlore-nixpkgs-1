From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hdrop: init at 0.2.4
Date: Fri, 01 Dec 2023 10:39:56 +0000
Message-ID: <267356.rc1411918092@nixpkgs.nixlore.dev>
In-Reply-To: <267356.r1759514295@nixpkgs.nixlore.dev>
References: <267356@nixpkgs.nixlore.dev> <267356.r1759514295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267356#discussion_r1411918092
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdrop/package.nix b/pkgs/by-name/hd/hdrop/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "hdrop";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Schweber";
> +    repo = "hdrop";
> +    rev = "${version}";

```suggestion
    rev = version;
```
