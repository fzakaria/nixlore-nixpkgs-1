From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Mon, 13 Apr 2026 14:07:34 +0000
Message-ID: <424464.rc3073536216@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc3073063505@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc3073063505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3073536216
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +83,17 @@ in
>                description = "Enable anonymous usage data collection, see <https://www.navidrome.org/docs/getting-started/insights/> for details.";
>                type = bool;
>              };
> +
> +            Plugins = {
> +              Enabled = mkEnableOption "Enable plugins in navidrome";

great point thank you!
