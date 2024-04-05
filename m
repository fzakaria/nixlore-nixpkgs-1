From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Fri, 05 Apr 2024 07:14:59 +0000
Message-ID: <298757.rc1553050466@nixpkgs.nixlore.dev>
In-Reply-To: <298757.rc1552339227@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.rc1552339227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1553050466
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

#301654
