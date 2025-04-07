From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 20:25:56 +0000
Message-ID: <396769.rc2031959183@nixpkgs.nixlore.dev>
In-Reply-To: <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2031959183
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "rust-adventure";
> +    repo = "skein";
> +    rev = "main";
> +    hash = "sha256-OjOb+bAWApHIjt4EsfM/fscB7T5chArRuUGb5RbYuTk=";
> +  };
> +
> +  # Use cargoHash instead of cargoSha256 (which is deprecated in newer Nixpkgs)
> +  cargoHash = "sha256-75VKMeIv9tnNMVBNrOTRJBBoXP6kabTBqIv2oUdiDUo=";

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-75VKMeIv9tnNMVBNrOTRJBBoXP6kabTBqIv2oUdiDUo=";
```
