From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 03:57:49 +0000
Message-ID: <411023.rc2141651879@nixpkgs.nixlore.dev>
In-Reply-To: <411023.rc2141620659@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.rc2141620659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141651879
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    make install PREFIX=$out
> +  '';
> +  checkInputs = [
> +    luapkgs.luacheck
> +    fennel-ls
> +  ];
> +  meta = {
> +    mainProgram = pname;

Im going to just remove it because it is only needed for nix run if there are multiple executables.

Thanks for the link btw :)

Edit: nvm fine... I feel like its probably better to leave it out tbh but I will add it anyway, in case someone wants to override pname instead of name but still have it launch antifennel for some reason
