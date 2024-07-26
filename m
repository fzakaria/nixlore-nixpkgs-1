From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 22:42:59 +0000
Message-ID: <326623.rc1693659463@nixpkgs.nixlore.dev>
In-Reply-To: <326623.patch.279d00a8f540@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.patch.279d00a8f540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693659463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    license = lib.licenses.agpl3Plus;
> +    homepage = "https://github.com/OpenVPN/openvpn3-linux/";
> +    changelog = "https://github.com/OpenVPN/openvpn3-linux/releases/tag/v${version}";
> +    maintainers = [
> +      lib.maintainers.shamilton
> +      lib.maintainers.kfears
> +      lib.maintainers.progrm_jarvis
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
      shamilton
      kfears
      progrm_jarvis
    ];
```
