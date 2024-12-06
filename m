From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mplcursors: init at 0.6
Date: Fri, 06 Dec 2024 14:24:02 +0000
Message-ID: <361795.rc1873421581@nixpkgs.nixlore.dev>
In-Reply-To: <361795.patch.e4489d13dd3b@nixpkgs.nixlore.dev>
References: <361795@nixpkgs.nixlore.dev> <361795.patch.e4489d13dd3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361795#discussion_r1873421581
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplcursors/default.nix b/pkgs/development/python-modules/mplcursors/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anntzer";
> +    repo = "mplcursors";
> +    rev = "v${version}";
> +    hash = "sha256-L5pJqRpgPRQEsRDoP10+Pi8uzH5TQNBuGRx7hIL1x7s=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
