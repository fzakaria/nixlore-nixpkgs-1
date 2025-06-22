From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Sun, 22 Jun 2025 15:17:08 +0000
Message-ID: <414337.rc2160378371@nixpkgs.nixlore.dev>
In-Reply-To: <414337.rc2153169125@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.rc2153169125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2160378371
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,147 @@
> [...]
> +      '';
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        User = "newt";
> +        Group = "newt";
> +        StateDirectory = "newt";
> +        WorkingDirectory = "%S/newt";

Fixed through StateDirectory :)
