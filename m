From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfbview: init at 0.6.0
Date: Fri, 19 Sep 2025 16:15:58 +0000
Message-ID: <416645.rc2363497737@nixpkgs.nixlore.dev>
In-Reply-To: <416645.rc2363468973@nixpkgs.nixlore.dev>
References: <416645@nixpkgs.nixlore.dev> <416645.rc2363468973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416645#discussion_r2363497737
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfbview/package.nix b/pkgs/by-name/jf/jfbview/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "PDF and image viewer for the Linux framebuffer";
> +    homepage = "https://github.com/jichu4n/jfbview";

It does not make a huge difference. Both are fine to me. Feel free to use `src.tag` :)
