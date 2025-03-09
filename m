From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuhaiin: init at 0.3.8
Date: Sun, 09 Mar 2025 19:17:06 +0000
Message-ID: <388488.rc1986398863@nixpkgs.nixlore.dev>
In-Reply-To: <388488.patch.28a422e6ad14@nixpkgs.nixlore.dev>
References: <388488@nixpkgs.nixlore.dev> <388488.patch.28a422e6ad14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388488#discussion_r1986398863
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yuhaiin/package.nix b/pkgs/by-name/yu/yuhaiin/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildGoModule rec {
> +  pname = "yuhaiin";
> +  version = "0.3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "yuhaiin";
> +    repo = "yuhaiin";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
