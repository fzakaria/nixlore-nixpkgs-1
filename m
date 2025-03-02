From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uniex: init at 0.1.6
Date: Sun, 02 Mar 2025 11:15:55 +0000
Message-ID: <371096.rc1976601797@nixpkgs.nixlore.dev>
In-Reply-To: <371096.rc1964585071@nixpkgs.nixlore.dev>
References: <371096@nixpkgs.nixlore.dev> <371096.rc1964585071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371096#discussion_r1976601797
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uniex/package.nix b/pkgs/by-name/un/uniex/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-JC8ihhdogyeeQ6BaLDoxzQ5VnK9zQ+Mc2Z68z4WvcE8=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +

Thank you!
Updated the updater-script-hints. (Have to update this on my other packages as asap ... !) 

Is the versionCheckHook as well a hard requirement for new packages?
 
Because of the current covered use-case scenarios for uniex this tool (within a pipeline) does not have a interactive command line parser for command line input options (only env vars or defaults) to configure, request or report its own version in a interactive way.
