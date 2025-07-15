From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 20:08:07 +0000
Message-ID: <425528.rc2208553225@nixpkgs.nixlore.dev>
In-Reply-To: <425528.rc2208345164@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.rc2208345164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208553225
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/default.nix b/pkgs/by-name/xf/xfox/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    meta = {
> +    description = "A tool to remap gamepads to act as a virtual xbox gamepad.";
> +    homepage = "https://github.com/pxlman/xfox";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      pxlman
> +    ];
> +  };

Seems that the package provides the `xfox` executable, which is the main thing the package provides. Thus, you should add mainProgram. 

https://github.com/NixOS/nixpkgs/blob/master/pkgs%2FREADME.md#meta-attributes
