From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:43:15 +0000
Message-ID: <334482.rc1796708780@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795814275@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795814275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796708780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      description = ''
> +        The URL where users can download the program's source code.
> +      '';
> +    };
> +
> +    mountPath = mkOption {
> +      type = with types; nullOr str;
> +      example = "pr-tracker.html";

yay, 429 again 😅 

Is the / optional? I would prefer it to write it out as they are usually required in such places.
