From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 03 May 2024 08:18:35 +0000
Message-ID: <279011.rc1588893050@nixpkgs.nixlore.dev>
In-Reply-To: <279011.rc1557568767@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.rc1557568767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1588893050
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +  json = pkgs.formats.json { };
> +in
> +{
> +  options.services.gancio = {
> +    enable = lib.mkEnableOption (
> +      lib.mdDoc ''
> +        A shared agenda for local communities.
> +        The first user to register, using `admin` as email, will be the initial gancio instance administrator.

removing that last part as the last versions of gancio create the admin user during the install process.
