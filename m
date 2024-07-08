From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jupysql: init at 0.10.11
Date: Mon, 08 Jul 2024 00:58:10 +0000
Message-ID: <325279.rc1667825957@nixpkgs.nixlore.dev>
In-Reply-To: <325279.patch.64b68ff76fc4@nixpkgs.nixlore.dev>
References: <325279@nixpkgs.nixlore.dev> <325279.patch.64b68ff76fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325279#discussion_r1667825957
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ploomber-core/default.nix b/pkgs/development/python-modules/ploomber-core/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ploomber";
> +    repo = "core";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-QUEnWFhf42ppoXoz3H/2SHtoPZOi6lbopsrbmEAk+1U=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
