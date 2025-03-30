From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 30 Mar 2025 15:24:35 +0000
Message-ID: <394621.rc2020183651@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.3a650273c41e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2020183651
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  # Skip postinstall which runs prisma commands
> +  npmFlags = [ "--ignore-scripts" ];
> +
> +  meta = {
> +    description = "Web UI for sharing expenses with your friends and family, a free and Open Source Alternative to Splitwise.";
> +    homepage = "https://spliit.app/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

You do not want to maintain it?
