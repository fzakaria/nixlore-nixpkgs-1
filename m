From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.bash_env: init at 0.13.0
Date: Thu, 19 Sep 2024 14:41:24 +0000
Message-ID: <343036.rc1766965919@nixpkgs.nixlore.dev>
In-Reply-To: <343036.patch.59a01e0a9f0b@nixpkgs.nixlore.dev>
References: <343036@nixpkgs.nixlore.dev> <343036.patch.59a01e0a9f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343036#discussion_r1766965919
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/bash-env.nix b/pkgs/shells/nushell/plugins/bash-env.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  cargoHash = "sha256-z5pl1QjNLldXuj2ZWPlMEr/IeR9Fx73ZYDisIhEFxnY=";
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    IOKit
> +    Foundation
> +  ];

I'm not sure if this is needed as I don't own a Mac, just copied this from the other plugins.
