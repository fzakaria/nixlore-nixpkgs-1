From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.emoji: init at 0.13.0
Date: Fri, 13 Jun 2025 04:35:01 +0000
Message-ID: <416330.rc2144185114@nixpkgs.nixlore.dev>
In-Reply-To: <416330.patch.8e0e2623c5c1@nixpkgs.nixlore.dev>
References: <416330@nixpkgs.nixlore.dev> <416330.patch.8e0e2623c5c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416330#discussion_r2144185114
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/emoji.nix b/pkgs/shells/nushell/plugins/emoji.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "nu_plugin_emoji";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    repo = "nu_plugin_emoji";
> +    owner = "fdncred";
> +    rev = "v${version}";

Will make this change.
