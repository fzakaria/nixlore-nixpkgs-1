From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Mon, 07 Jul 2025 18:51:42 +0000
Message-ID: <418337.rc2190818075@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2188744543@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2188744543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2190818075
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -101,6 +155,5 @@ buildGoModule rec {
>      changelog = "https://github.com/lightninglabs/lightning-terminal/releases/tag/v${version}";
>      maintainers = with lib.maintainers; [ HannahMR ];
>      mainProgram = "litcli";

@ju1m Thanks for explaining! That makes sense.
I'm still learning Nix. Now I see that litcli is a better candidate for `mainProgram`.
