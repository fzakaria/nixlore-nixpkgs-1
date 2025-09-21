From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxydetox: init at 0.12.0
Date: Sun, 21 Sep 2025 10:56:13 +0000
Message-ID: <409479.rc2366174934@nixpkgs.nixlore.dev>
In-Reply-To: <409479.patch.339dee5d8bc5@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev> <409479.patch.339dee5d8bc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479#discussion_r2366174934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxydetox/package.nix b/pkgs/by-name/pr/proxydetox/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "proxydetox";
> +  version = "0.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kiron1";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
