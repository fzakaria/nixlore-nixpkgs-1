From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/hooks/xfce4-dev-tools: document hook
Date: Thu, 31 Oct 2024 21:49:34 +0000
Message-ID: <351512.rc1825206065@nixpkgs.nixlore.dev>
In-Reply-To: <351512.rc1824704410@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev> <351512.rc1824704410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512#discussion_r1825206065
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/xfce4-dev-tools.section.md b/doc/hooks/xfce4-dev-tools.section.md
> @@ -0,0 +1,5 @@
> +# `xfce.xfce4-dev-tools` {#xfce4-dev-tools}
> +
> +This setup hook attempts to run `xdt-autogen` in `xdtAutogenPhase`, which is part of `preConfigurePhases`.
> +
> +{#dontUseXdtAutogenPhase} This behavior can be disabled by setting `dontUseXdtAutogenPhase` to `true`.

Fixed. Apparently, this needs to be a pseudo-link in the form `[]{#dontUseXdtAutogenPhase}` when it's not part of a heading.
