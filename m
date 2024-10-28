From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/hooks/xfce4-dev-tools: document hook
Date: Mon, 28 Oct 2024 03:11:56 +0000
Message-ID: <351512.rc1818321892@nixpkgs.nixlore.dev>
In-Reply-To: <351512.rc1818019709@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev> <351512.rc1818019709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512#discussion_r1818321892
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

Removed this part of the manual section, since it doesn't work and will be removed by https://github.com/NixOS/nixpkgs/pull/351781
