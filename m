From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Wed, 29 Nov 2023 17:33:20 +0000
Message-ID: <268299.rc1409647055@nixpkgs.nixlore.dev>
In-Reply-To: <268299.rc1398260784@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.rc1398260784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1409647055
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.zsa.io/flash/";
> +    description = "Application for ZSA keyboards";
> +    maintainers = [ lib.maintainers.jankaifer ];

Added :+1:
