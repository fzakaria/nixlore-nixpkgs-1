From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-browser: init at 117.0.5938.157
Date: Wed, 18 Oct 2023 16:42:05 +0000
Message-ID: <261718.rc1364204611@nixpkgs.nixlore.dev>
In-Reply-To: <261718.r1685608158@nixpkgs.nixlore.dev>
References: <261718@nixpkgs.nixlore.dev> <261718.r1685608158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261718#discussion_r1364204611
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/thorium-browser/default.nix b/pkgs/applications/networking/browsers/thorium-browser/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Compiler-optimized Chromium fork";
> +    homepage = "https://thorium.rocks";
> +    sourceProvenance = with sourceTypes; [binaryNativeCode];

Is source-based build not possible here?
