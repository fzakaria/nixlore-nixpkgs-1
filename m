From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Thu, 14 Nov 2024 07:21:08 +0000
Message-ID: <337730.rc1841684224@nixpkgs.nixlore.dev>
In-Reply-To: <337730.rc1841183970@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev> <337730.rc1841183970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#discussion_r1841684224
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqttx-cli/package.nix b/pkgs/by-name/mq/mqttx-cli/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  nativeBuildInputs = [
> +    nodejs
> +    yarnConfigHook
> +    yarnInstallHook
> +  ];
> +
> +  preConfigure = ''
> +    cd cli

I ran nixpkgs-review on a x86_64-darwin machine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 337730`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- mqttx-cli
