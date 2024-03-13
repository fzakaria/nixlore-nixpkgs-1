From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpustat: init at 0.1.5
Date: Wed, 13 Mar 2024 13:08:19 +0000
Message-ID: <292338.rc1523229817@nixpkgs.nixlore.dev>
In-Reply-To: <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
References: <292338@nixpkgs.nixlore.dev> <292338.patch.db0bcdd637d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292338#discussion_r1523229817
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "arduano";
> +    repo = "gpustat";
> +    rev = "v${version}";
> +    sha256 = "sha256-zJuadQfyGJemjvkigC77Ql112w5alFrFg3hRnX9io58=";
> +  };
> +
> +  cargoSha256 = "sha256-GNYEc7XYmO1tSqJx0KVPBW/Wq8PmjDpJBle0NYj7bkI=";

```suggestion
  cargoHash = "sha256-GNYEc7XYmO1tSqJx0KVPBW/Wq8PmjDpJBle0NYj7bkI=";
```
