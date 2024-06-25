From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Tue, 25 Jun 2024 14:00:08 +0000
Message-ID: <322396.rc1652878961@nixpkgs.nixlore.dev>
In-Reply-To: <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev> <322396.patch.d38f87d88a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#discussion_r1652878961
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Highly impure tests, which fail to run in the sandbox
> +  doCheck = false;
> +  # checkFlags = [
> +  #   "--skip=xwayland-satellite::tests::integration"
> +  # ];
> +
> +  meta = with lib; {
> +    description = "Program for rootless Xwayland integration to any Wayland compositor";

```suggestion
    description = "Rootless Xwayland integration to any Wayland compositor implementing xdg_wm_base";
```
