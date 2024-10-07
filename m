From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pulumi-hcloud: init at 1.20.4
Date: Mon, 07 Oct 2024 13:24:28 +0000
Message-ID: <346917.rc1790222000@nixpkgs.nixlore.dev>
In-Reply-To: <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
References: <346917@nixpkgs.nixlore.dev> <346917.patch.a592354e4a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346917#discussion_r1790222000
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi-hcloud/default.nix b/pkgs/development/python-modules/pulumi-hcloud/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "pulumi-hcloud";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-m9MRXDTSC0K1raoH9gKPuxdwvUEnZ/ulp32xlY1Hsdo=";
> +  };
> +
> +  sourceRoot = "${src.name}/sdk/python";
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
