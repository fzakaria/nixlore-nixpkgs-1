From: "pxlman" <pxlman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 19:39:24 +0000
Message-ID: <425528.rc2208499183@nixpkgs.nixlore.dev>
In-Reply-To: <425528.rc2208345164@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.rc2208345164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208499183
X-GitHub-Login: pxlman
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

was it a must?
