From: "Morxemplum" <Morxemplum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher-{client,ui-qt}: init at 1.1.2
Date: Sat, 14 Dec 2024 20:42:00 +0000
Message-ID: <365142.rc1885383240@nixpkgs.nixlore.dev>
In-Reply-To: <365142.rc1885111598@nixpkgs.nixlore.dev>
References: <365142@nixpkgs.nixlore.dev> <365142.rc1885111598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365142#discussion_r1885383240
X-GitHub-Login: Morxemplum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  cmakeFlags =
> +    [
> +      "-DUSE_OWN_CURL=OFF"
> +      "-DENABLE_DEV_PATHS=OFF"
> +      "-Wno-dev"
> +      "-DCMAKE_BUILD_TYPE=Release"
> +      "-DGAMEWINDOW_SYSTEM=GLFW"
> +      "-DUSE_SDL3_AUDIO=OFF"

Interesting, This must be a guideline that was adopted in the time between the previous pull request and this one.
