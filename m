From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqttx-cli: init at 1.11.0
Date: Thu, 14 Nov 2024 02:35:57 +0000
Message-ID: <337730.rc1841481998@nixpkgs.nixlore.dev>
In-Reply-To: <337730.rc1841183970@nixpkgs.nixlore.dev>
References: <337730@nixpkgs.nixlore.dev> <337730.rc1841183970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337730#discussion_r1841481998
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

I am not able to reproduce the build failure on my x86_64-darwin machine...
I know that hydra is using rosetta on aarch64-darwin to build x86_64-darwin packages, so it may be an issue with that. I will try building it on an aarch64-darwin machine when I have the time.
