From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 13 Jan 2026 22:57:26 +0000
Message-ID: <398667.rc2688386965@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2564082389@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2564082389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2688386965
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  pname = "headplane";
> +  # Note, if you are upgrading this, you should upgrade headplane-agent at the same time
> +  version = "0.6.1";
> +  pnpmDepsHash =
> +    if stdenv.hostPlatform.isDarwin then
> +      "sha256-H06zDYElXXiZepqxH/uCdePW6jB6VjiAX7bXnVjxwq0="
> +    else
> +      "sha256-KyUcaR2Lvu5kT8arr4ZO8rCa5HWXTqmk8C7P8WoYK+c=";

```suggestion
  pnpmDepsHash = "sha256-MpF9vEywDu5TXy1+xOMCViJN234DTWuo7AR+CE42yf0=";
```
in combination with https://github.com/NixOS/nixpkgs/pull/398667/changes#r2589551823
