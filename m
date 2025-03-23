From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofaxip: init at 1.4-2
Date: Sun, 23 Mar 2025 03:45:37 +0000
Message-ID: <391990.rc2009003573@nixpkgs.nixlore.dev>
In-Reply-To: <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
References: <391990@nixpkgs.nixlore.dev> <391990.patch.ee98c16f27a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391990#discussion_r2009003573
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gofaxip/package.nix b/pkgs/by-name/go/gofaxip/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorHash = null;
> +
> +  env.CI = "1";
> +
> +  meta = {
> +    description = "T.38 backend for HylaFAX using FreeSWITCH";
> +    homepage = "https://github.com/gonicus/gofaxip";

```suggestion
    homepage = "https://github.com/gonicus/gofaxip";
    changelog = "https://github.com/gonicus/gofaxip/releases/tag/v${finalAttrs.version}";
```
