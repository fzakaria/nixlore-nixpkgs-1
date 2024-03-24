From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib60870: init at 2.3.2
Date: Sun, 24 Mar 2024 11:31:20 +0000
Message-ID: <298583.rc1536793790@nixpkgs.nixlore.dev>
In-Reply-To: <298583.patch.1a4591f71467@nixpkgs.nixlore.dev>
References: <298583@nixpkgs.nixlore.dev> <298583.patch.1a4591f71467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298583#discussion_r1536793790
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib60870/package.nix b/pkgs/by-name/li/lib60870/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "lib60870";
> +  version = "2.3.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mz-automation";
> +    repo = "lib60870";
> +    rev = "53a6b3c1cf3023e51cf81763b1ccf048edcd1c64";

```suggestion
    rev = "v${finalAttrs.version}";
```
