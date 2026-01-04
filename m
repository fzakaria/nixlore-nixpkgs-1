From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sun, 04 Jan 2026 16:22:57 +0000
Message-ID: <399463.rc2659774404@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2658680196@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2658680196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2659774404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  systemd, # section_systemd + section_timesyncd
> +  procps, # section_ps and mkjob
> +  util-linux, # section_df and check_mk_caching_agent (flock)
> +  gnugrep, # section_mem and many others
> +  perl, # section_fileinfo
> +  coreutils, # everything
> +  findutils, # postfix among others
> +  iproute2, # section_lnx_if and section_tcp

Those comments need to be kept updated and most of those tools are pretty common unix tools which probably are already there in the systemd unit anyway.

Also some of the comments really describe what is written there and do not add extra information or help to understand the code.
