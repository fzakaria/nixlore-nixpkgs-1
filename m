From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 19:52:16 +0000
Message-ID: <298757.rc1552339227@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.5c6326e5ba24@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.5c6326e5ba24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1552339227
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_wmi_plus/default.nix
> @@ -1,46 +1,74 @@
> [...]
> +  pname = "check_wmi_plus";
>    version = "1.65";
>  
>    # We fetch from github.com instead of the proper upstream as nix-build errors
>    # out with 406 when trying to fetch the sources
>    src = fetchFromGitHub {
>      owner = "speartail";
>      repo = "checkwmiplus";

This repository is dead since October 2021, <https://github.com/speartail/checkwmiplus/commit/37fa4f9a671ce1e281e5ac79d2d8cb4425cf7b16>.

On a first glance I was unable to find another repository, but tarballs on the author's webpage: https://edcint.co.nz/checkwmiplus/releases/
