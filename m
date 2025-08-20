From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Wed, 20 Aug 2025 20:55:44 +0000
Message-ID: <263404.rc2289278086@nixpkgs.nixlore.dev>
In-Reply-To: <263404.rc2289228825@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev> <263404.rc2289228825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#discussion_r2289278086
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      should also install the browser extension if you haven't already. You can download
> +      it from the [Firefox Add-ons](https://addons.mozilla.org/firefox/addon/pwas-for-firefox/)
> +      website.
> +
> +      To install the package on NixOS, you need to add the following options:
> +
> +      ```
> +      programs.firefox.nativeMessagingHosts.packages = [ pkgs.firefoxpwa ];

Probably more helpful to open a new PR than make a suggestion on one that's over a year since merge.
