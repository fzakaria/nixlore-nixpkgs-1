From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Wed, 16 Jul 2025 06:23:01 +0000
Message-ID: <425528.rc2209377670@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2209377670
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    description = "Tool to remap gamepads to act as a virtual xbox gamepad.";
> +    homepage = "https://github.com/pxlman/xfox";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      pxlman
> +    ];
> +  };

And mainProgram should be there too, as `xfox` is the only executable
```suggestion
    mainProgram = "xfox";
  };
```
