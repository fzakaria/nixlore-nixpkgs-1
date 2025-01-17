From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Fri, 17 Jan 2025 15:25:39 +0000
Message-ID: <345652.rc1920354740@nixpkgs.nixlore.dev>
In-Reply-To: <345652.rc1784532017@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.rc1784532017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1920354740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omada-sdn-controller/package.nix b/pkgs/by-name/om/omada-sdn-controller/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +}:
> +
> +let
> +  # The 'arch' command is required during runtime with is equivalent to 'uname -m':
> +  arch = writeScriptBin "arch" "uname -m";
> +
> +  # Java 17 is supported, pin to avoid unsupported dependency upgrades.
> +  jre = openjdk17;

jre is equal to jdk for newer versions. Not sure what I meant with the other. Just skip it.
