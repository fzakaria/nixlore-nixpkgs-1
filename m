From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 13:21:59 +0000
Message-ID: <275281.rc1432708286@nixpkgs.nixlore.dev>
In-Reply-To: <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.patch.3c4ddf82842a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1432708286
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +          Manages the configuration files declaratively. For all the configuration
> +          options, see <https://jcorporation.github.io/myMPD/configuration/configuration-files>.
> +
> +          Each key represents the "File" column from the upstream configuration table, and the
> +          value is the content of that file.
> +
> +          The configuration is automatically written at service start-up, so it is
> +          possible to change their values after the first start of the service.

It sounds to me a bit as if you suggest to change the values imperatively? I'm not sure what would be the consequences of that, but for sure the values will be overridden when the service restarts, so why imply that?
