From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/hooks/xfce4-dev-tools: document hook
Date: Sun, 27 Oct 2024 20:46:26 +0000
Message-ID: <351512.rc1818179359@nixpkgs.nixlore.dev>
In-Reply-To: <351512.rc1818019709@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev> <351512.rc1818019709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512#discussion_r1818179359
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
> @@ -0,0 +1,5 @@
> +# `xfce.xfce4-dev-tools` {#xfce4-dev-tools}
> +
> +This setup hook attempts to run `xdt-autogen` in `configurePhase`. This behavior can be disabled by setting `dontUseXdtAutogenPhase` to `true`.
> +
> +Additionally, it appends its `share/aclocal` path to [the Autoconf macro search path](https://www.gnu.org/software/automake/manual/html_node/Macro-Search-Path.html#Modifying-the-Macro-Search-Path_003a-_002d_002daclocal_002dpath_002fACLOCAL_005fPATH).

> Though in any case I think I will try removing these lines [soon](https://github.com/bobby285271/nixpkgs/blob/upd/xfce-4.20/pkgs/desktops/xfce/core/xfce4-dev-tools/setup-hook.sh) 😂

Should we wait until then to merge this PR?
