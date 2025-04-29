From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Tue, 29 Apr 2025 04:18:03 +0000
Message-ID: <350065.rc2065409126@nixpkgs.nixlore.dev>
In-Reply-To: <350065.rc2061602764@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev> <350065.rc2061602764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#discussion_r2065409126
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
> @@ -0,0 +1,87 @@
> [...]
> +        '';
> +
> +      serviceConfig = {
> +        Type = "simple";
> +
> +        DynamicUser = true;
> +        StateDirectory = "shoko";
> +        StateDirectoryMode = 750;

Yeah sorry, not looking into this right now. Can be done in a follow-up PR by me or someone else. Or if this doesn't get merged for a while, I'll do it at some point.
