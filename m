From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop-notifications: init at 1.2.11
Date: Sat, 14 Jun 2025 04:06:46 +0000
Message-ID: <416331.rc2146418730@nixpkgs.nixlore.dev>
In-Reply-To: <416331.patch.234f18fd84bc@nixpkgs.nixlore.dev>
References: <416331@nixpkgs.nixlore.dev> <416331.patch.234f18fd84bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416331#discussion_r2146418730
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/desktop-notifications.nix b/pkgs/shells/nushell/plugins/desktop-notifications.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "de4464bf6ce6503977ee2bd41f11aeabc49214aa"; # No tag for nushell 0.104.0
> +    hash = "sha256-ZQ1zOYcGTfHhRAnDxVxcZ740yF2nccIOWL+yuShhs0Y=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-DrHWdwljPsPkzbM9mok5x7gn6Op1ytwg67+HtcZg8G8=";
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];

Thanks!
