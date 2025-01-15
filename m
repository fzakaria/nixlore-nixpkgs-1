From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add `autoDeployCharts` option and use systemd-tmpfiles for content activation
Date: Wed, 15 Jan 2025 15:08:38 +0000
Message-ID: <374017.rc1916825076@nixpkgs.nixlore.dev>
In-Reply-To: <374017.rc1916773274@nixpkgs.nixlore.dev>
References: <374017@nixpkgs.nixlore.dev> <374017.rc1916773274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1916825076
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -361,6 +361,8 @@
>  - The paperless module now has an option for regular automatic export of
>    documents data using the integrated document exporter.
>  
> +- `services.k3s` now provides the [](#opt-services.k3s.autoDeployCharts) option that allows to automatically deploy Helm charts via the k3s Helm controller.

Oh true, now that you say it I'm not even sure that this kind of option referencing works outside of option descriptions. I changed it to `autoDeployCharts` for now.
