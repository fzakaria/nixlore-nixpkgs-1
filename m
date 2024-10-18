From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Fri, 18 Oct 2024 22:59:06 +0000
Message-ID: <348105.rc1807080847@nixpkgs.nixlore.dev>
In-Reply-To: <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1807080847
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,

This appears to be unused.

```suggestion
```

Aside from that, this looks good to me
