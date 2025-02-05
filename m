From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: update apps, move notify_push app into `nextcloud-notify_push` package
Date: Wed, 05 Feb 2025 18:11:19 +0000
Message-ID: <379558.rc1943439968@nixpkgs.nixlore.dev>
In-Reply-To: <379558.rc1942981758@nixpkgs.nixlore.dev>
References: <379558@nixpkgs.nixlore.dev> <379558.rc1942981758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379558#discussion_r1943439968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
> @@ -20,6 +26,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      hash = "sha256-4yCs4Q25PhYVICAIFlNiRTOFvL0JdmUwR5bNxp54GiA=";
> +      license = "agpl3Plus";
> +      homepage = "https://github.com/nextcloud/notify_push";
> +      url = "https://github.com/nextcloud-releases/notify_push/releases/download/v${version}/notify_push-v${version}.tar.gz";
> +      description = ''
> +        Push update support for desktop app.
> +
> +        Once the app is installed, the push binary needs to be setup. You can either use the setup wizard with `occ notify_push:setup` or see the [README](http://github.com/nextcloud/notify_push) for detailed setup instructions

Added a different sentence about the server-side requirements.
