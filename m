From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ws-protocol: init at 1.4.0
Date: Sun, 27 Apr 2025 06:16:07 +0000
Message-ID: <393027.rc2062384078@nixpkgs.nixlore.dev>
In-Reply-To: <393027.rc2061926661@nixpkgs.nixlore.dev>
References: <393027@nixpkgs.nixlore.dev> <393027.rc2061926661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393027#discussion_r2062384078
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "ws-protocol";
> +    tag = "releases/cpp/v${finalAttrs.version}";
> +    hash = "sha256-JMCwxShOOv1PSrlKiPGtsCgKJVR+7ds9otKrlPHfIio=";
> +  };
> +
> +  patches = [
> +    ./0001-cpp-foxglove-websocket-Add-cmake-and-pkg-config-inst.patch
> +    ./0002-cpp-foxglove-websocket-Add-missing-libraries-for-Dar.patch

Thanks. Moved to upstream patch set ;-)
