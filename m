From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Wed, 13 Nov 2024 09:24:51 +0000
Message-ID: <337730.rc1839824657@nixpkgs.nixlore.dev>
In-Reply-To: <337730.rc1839779966@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev> <337730.rc1839779966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#discussion_r1839824657
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqttx-cli/package.nix b/pkgs/by-name/mq/mqttx-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  };
> +
> +  patches = [
> +    # moves @faker-js/faker from devDependencies to dependencies
> +    # because the final package depends on it
> +    # https://github.com/emqx/MQTTX/pull/1801
> +    (fetchpatch {
> +      url = "https://github.com/emqx/MQTTX/commit/4df2902e6f2a05f0b54dbc710128c262cb8c3201.patch";

Thanks!
Updated the commit.
