From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 30 May 2026 12:04:17 +0000
Message-ID: <369574.rc3328715993@nixpkgs.nixlore.dev>
In-Reply-To: <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.patch.253813e0bbb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r3328715993
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  passthru.updateScript = gitUpdater { };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Fullscreen overlay UI for GPU Screen Recorder in the style of ShadowPlay";
> +    homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui/about/";

Their homepage doesn't even load in the browser, I'd be concerned if the code is somehow tampered with since it's hosted on the same domain.

https://github.com/user-attachments/assets/dd03b934-c8cb-44c8-8445-9b462f84e35e
