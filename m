From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 13:05:34 +0000
Message-ID: <386318.rc1976623305@nixpkgs.nixlore.dev>
In-Reply-To: <386318.rc1976610856@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev> <386318.rc1976610856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#discussion_r1976623305
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -57,7 +58,8 @@ in
>                  config.services.h2o.defaultHTTPListenPort
>                '';
>                description = ''
> -                Override the default HTTP port for this virtual host.
> +                Override the default HTTP port for this virtual host. See
> +                <https://h2o.examp1e.net/configure/base_directives.html#listen>.

Or maybe worded more clearly, this `#listen` section is the closest I can get the user to the documentation about the port; there is no `#port` or `#listen.port`.
