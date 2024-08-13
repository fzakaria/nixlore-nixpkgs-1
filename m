From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Tue, 13 Aug 2024 09:03:00 +0000
Message-ID: <264454.rc1714936228@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1714936228
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      "-X ${BUILD_PATH}.buildSource=${src.gitRepoUrl}"
> +    ];
> +
> +  # integration tests require root access
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Free and open-source application firewall that does the heavy lifting for you";

```suggestion
  meta = {
    changelog = "https://github.com/safing/portmaster/releases/tag/v${version}";
    description = "Free and open-source application firewall that does the heavy lifting for you";
```
