From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerotier: add zerotier-systemd-manager AND corresponding service option
Date: Sun, 22 Jun 2025 09:10:30 +0000
Message-ID: <417102.rc2160273712@nixpkgs.nixlore.dev>
In-Reply-To: <417102.patch.18531dbee843@nixpkgs.nixlore.dev>
References: <417102@nixpkgs.nixlore.dev> <417102.patch.18531dbee843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417102#discussion_r2160273712
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zerotier-systemd-manager/package.nix b/pkgs/by-name/ze/zerotier-systemd-manager/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "zerotier-systemd-manager";
> +    rev = "v${version}";
> +    sha256 = "sha256-vq6AqrA9ryzLcLEsPD2KbBZhF5YjF48ErIWb8e3b9JI=";
> +  };
> +
> +  vendorHash = "sha256-40e/FFzHbWo0+bZoHQWzM7D60VUEr+ipxc5Tl0X9E2A=";
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

https://github.com/NixOS/nixpkgs/issues/371862
