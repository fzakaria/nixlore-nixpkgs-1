From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Wed, 20 Dec 2023 11:36:36 +0000
Message-ID: <271503.rc1432605923@nixpkgs.nixlore.dev>
In-Reply-To: <271503.rc1412698064@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.rc1412698064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1432605923
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-cli/package.nix b/pkgs/by-name/li/livekit-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  subPackages = [ "cmd/livekit-cli" ];
> +
> +  meta = with lib; {
> +    description = "Command line interface to LiveKit";
> +    homepage = "https://livekit.io/";
> +    mainProgram = "livekit-cli";
> +    license = with licenses; [ asl20 ];

This is not a requirement, tho. Singleton lists are allowed.

It merely says something clear: a list with multiple elements implies multiple individuals.
