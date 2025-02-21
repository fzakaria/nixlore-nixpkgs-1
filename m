From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-provider-aws: init at 1.28.11
Date: Fri, 21 Feb 2025 19:36:33 +0000
Message-ID: <273001.rc1966068522@nixpkgs.nixlore.dev>
In-Reply-To: <273001.r2634044454@nixpkgs.nixlore.dev>
References: <273001@nixpkgs.nixlore.dev> <273001.r2634044454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273001#discussion_r1966068522
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cloud-provider-aws/default.nix b/pkgs/applications/networking/cluster/cloud-provider-aws/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "-s -w -X k8s.io/component-base/version.gitVersion=v${version} -X main.gitVersion=v${version}"
> +  ];
> +
> +  vendorHash = "sha256-Msmc/yVYBAnuKUk77846BznaUGu6ZFbD8CqldoHJ/u8=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
