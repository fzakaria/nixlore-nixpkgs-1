From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vi-mongo: init at 0.1.22
Date: Sun, 16 Feb 2025 18:15:34 +0000
Message-ID: <382525.rc1957383500@nixpkgs.nixlore.dev>
In-Reply-To: <382525.patch.91bbf2540a4e@nixpkgs.nixlore.dev>
References: <382525@nixpkgs.nixlore.dev> <382525.patch.91bbf2540a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382525#discussion_r1957383500
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vi-mongo/package.nix b/pkgs/by-name/vi/vi-mongo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "kopecmaciej";
> +    repo = "vi-mongo";
> +    tag = "v${version}";
> +    hash = "sha256-OKeflsr823Z9KBgymJG2Z9C4OFxdbW8LzVCWLahMJ0s=";
> +  };
> +
> +  vendorHash = "sha256-rKXrmK0ns3FB6EGyCJ2nYrCUsQ7yPm8dmzJioiVzHIc=";
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
