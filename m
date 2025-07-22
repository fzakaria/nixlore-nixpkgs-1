From: "MiaFoxcat" <MiaFoxcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Tue, 22 Jul 2025 21:20:56 +0000
Message-ID: <422943.rc2223851758@nixpkgs.nixlore.dev>
In-Reply-To: <422943.rc2223112700@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.rc2223112700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2223851758
X-GitHub-Login: MiaFoxcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -287,6 +287,45 @@ in
> [...]
> +              description = "File path containing the authentication secret.";
> +            };
> +            serverId = lib.mkOption {
> +              type = lib.types.str;
> +              default = "";
> +              description = ''
> +                Restrict logins to a specific server (optional, but recommended).
> +                You can find a Discord server's  by right-clicking the server icon,

Thanks, somehow missed that.
