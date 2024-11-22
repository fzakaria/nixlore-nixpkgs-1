From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherguard: init at 0.3.5-f5
Date: Fri, 22 Nov 2024 08:01:39 +0000
Message-ID: <354933.rc1853435730@nixpkgs.nixlore.dev>
In-Reply-To: <354933.patch.488a41bcbcd9@nixpkgs.nixlore.dev>
References: <354933@nixpkgs.nixlore.dev> <354933.patch.488a41bcbcd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354933#discussion_r1853435730
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etherguard/package.nix b/pkgs/by-name/et/etherguard/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "etherguard";
> +  version = "0.3.5-f5";
> +  src = fetchFromGitHub {
> +    owner = "KusakabeShi";
> +    repo = "EtherGuard-VPN";
> +    rev = "v0.3.5-f5";

```suggestion
    rev = "v${version}";
```
