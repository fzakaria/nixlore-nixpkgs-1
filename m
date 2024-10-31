From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/hooks/xfce4-dev-tools: document hook
Date: Thu, 31 Oct 2024 15:43:17 +0000
Message-ID: <351512.rc1824704410@nixpkgs.nixlore.dev>
In-Reply-To: <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
References: <351512@nixpkgs.nixlore.dev> <351512.patch.1eeac533297e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351512#discussion_r1824704410
X-GitHub-Login: bobby285271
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

For some reason `{#dontUseXdtAutogenPhase}` is rendered as-is for me though I also see this elsewhere, searching `{#` :joy:

https://github.com/user-attachments/assets/5770ce8e-2a09-49d9-b8b7-2f6f4c158218
