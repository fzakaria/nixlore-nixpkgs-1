From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] {wayfire, wayfire-plugins-extra}: 0.8.0 -> 0.8.1; wayfirePlugins.{focus-request,wayfire-shadows,wwp-switcher}: init
Date: Mon, 25 Mar 2024 15:07:01 +0000
Message-ID: <296824.rc1537748281@nixpkgs.nixlore.dev>
In-Reply-To: <296824.patch.efae95be3da6@nixpkgs.nixlore.dev>
References: <296824@nixpkgs.nixlore.dev> <296824.patch.efae95be3da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296824#discussion_r1537748281
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix b/pkgs/applications/window-managers/wayfire/wayfire-shadows.nix
> @@ -0,0 +1,58 @@
> [...]
> +    PKG_CONFIG_WAYFIRE_PLUGINDIR = "${placeholder "out"}/lib/wayfire";
> +    PKG_CONFIG_WAYFIRE_METADATADIR = "${placeholder "out"}/share/wayfire/metadata";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    homepage = "https://github.com/wayfire-shadows";

404
