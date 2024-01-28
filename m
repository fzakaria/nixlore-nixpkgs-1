From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Sun, 28 Jan 2024 10:56:34 +0000
Message-ID: <284010.rc1468820257@nixpkgs.nixlore.dev>
In-Reply-To: <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev> <284010.patch.1dc8a2c39ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#discussion_r1468820257
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    Foundation
> +    IOKit
> +    Metal
> +    Security
> +    SystemConfiguration
> +    VideoToolbox
> +  ]) ++ lib.optionals stdenv.isLinux [
> +    alsa-lib

I know this has been added by nix-init, but as zed currently does not support Linux, this feels redundant.
