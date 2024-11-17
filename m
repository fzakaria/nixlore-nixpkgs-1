From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtsam: init at 4.2
Date: Sun, 17 Nov 2024 16:04:08 +0000
Message-ID: <277630.rc1845505787@nixpkgs.nixlore.dev>
In-Reply-To: <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
References: <277630@nixpkgs.nixlore.dev> <277630.patch.e29dbd9a5e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277630#discussion_r1845505787
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gtsam";
> +  version = "4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "borglab";
> +    repo = "gtsam";
> +    rev = "${version}";

```suggestion
    rev = "refs/tags/${version}";
```
