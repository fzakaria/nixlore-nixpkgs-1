From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Fri, 17 Jan 2025 16:49:04 +0000
Message-ID: <345652.rc1920471350@nixpkgs.nixlore.dev>
In-Reply-To: <345652.rc1784532017@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev> <345652.rc1784532017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#discussion_r1920471350
X-GitHub-Login: pathob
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

No worries, I'm already happy if you're still looking at this PR after that long time :D

I will mark some conversations as resolved, but I'm not fully done yet. I will re-request review then. Thank you!
