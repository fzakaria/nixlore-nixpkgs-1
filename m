From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Fri, 07 Feb 2025 04:02:44 +0000
Message-ID: <369574.rc1945923543@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r1945923543
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gpu-screen-recorder-ui";
> +  version = "1.1.4";
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/${pname}";
> +    rev = version;
> +    hash = "sha256-n9RGlsgm2DzjAUxHUyh2l0UDUrMx20pYqTxSKPihAYY=";

```suggestion
    hash = "sha256-8KBBuZhb5e/Xh2MwxHSVXLETQz9Koi+0IEdp2adp0aM=";
```
