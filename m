From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.gitui: init at 0-unstable-2025-05-26
Date: Mon, 26 May 2025 16:56:34 +0000
Message-ID: <411158.rc2107655702@nixpkgs.nixlore.dev>
In-Reply-To: <411158.patch.523818e7ca24@nixpkgs.nixlore.dev>
References: <411158@nixpkgs.nixlore.dev> <411158.patch.523818e7ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411158#discussion_r2107655702
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/gitui/default.nix b/pkgs/by-name/ya/yazi/plugins/gitui/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Plugin for Yazi to manage git repos with gitui";
> +    homepage = "https://github.com/gclarkjr5/gitui.yazi";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.felipe-9 ];

```suggestion
    maintainers = with lib.maintainers;  [ felipe-9 ];
```
