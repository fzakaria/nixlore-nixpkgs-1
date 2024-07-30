From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.plugin-sudope: init at 0-unstable-2021-04-11
Date: Tue, 30 Jul 2024 07:43:55 +0000
Message-ID: <318936.rc1696482601@nixpkgs.nixlore.dev>
In-Reply-To: <318936.rc1696406559@nixpkgs.nixlore.dev>
References: <318936@nixpkgs.nixlore.dev> <318936.rc1696406559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318936#discussion_r1696482601
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/plugin-sudope.nix b/pkgs/shells/fish/plugins/plugin-sudope.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "83919a692bc1194aa322f3627c859fecace5f496";
> +    hash = "sha256-pD4rNuqg6TG22L9m8425CO2iqcYm8JaAEXIVa0H/v/U=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Quickly put 'sudo' in your command";

Adding this would be redundant since the package is already in fishPlugins.
