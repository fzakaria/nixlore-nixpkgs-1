From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchcrepe: init at 0.0.23
Date: Wed, 07 Aug 2024 12:13:45 +0000
Message-ID: <332961.rc1706894572@nixpkgs.nixlore.dev>
In-Reply-To: <332961.patch.cf08c1909849@nixpkgs.nixlore.dev>
References: <332961@nixpkgs.nixlore.dev> <332961.patch.cf08c1909849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332961#discussion_r1706894572
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcrepe/default.nix b/pkgs/development/python-modules/torchcrepe/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "maxrmorrison";
> +    repo = "torchcrepe";
> +    # No releases: https://github.com/maxrmorrison/torchcrepe/commit/e2c305878ec7a89aec85a01f8d223a75a36d30b6
> +    rev = "e2c305878ec7a89aec85a01f8d223a75a36d30b6";
> +    hash = "sha256-fhBU5KFDNDG4g4KNivE/dRpMPyu1QNa9xKN6HIz3tK4=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
Besides this, LGTM.
