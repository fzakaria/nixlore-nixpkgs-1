From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 20:10:13 +0000
Message-ID: <425528.rc2208557696@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208557696
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    python3Packages.libevdev
> +    python3Packages.setuptools
> +  ];
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "evdev-binary" "evdev"
> +      '';
> +    meta = {
> +    description = "Tool to remap gamepads to act as a virtual xbox gamepad.";

```suggestion
    description = "Tool to remap gamepads to act as a virtual xbox gamepad";
```
