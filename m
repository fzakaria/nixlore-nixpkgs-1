From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Fri, 22 Nov 2024 08:04:30 +0000
Message-ID: <303669.rc1853439191@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1852924129@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1852924129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1853439191
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,37 +1,138 @@
> [...]
> +        {
> +          mainProgram = "plover";
> +          broken = stdenv.hostPlatform.isDarwin;
> +          description = "OpenSteno Plover stenography software";
> +          maintainers = builtins.attrValue {
> +            inherit (maintainers) FirelightFlagboy twey kovirobi;
> +          };
> +          license = licenses.gpl2;

Done, I've verified the license used by plover and seems to be gpl2 or later.
I've added the homepage
