From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit: init at 1.5.1
Date: Tue, 19 Dec 2023 04:42:39 +0000
Message-ID: <271503.rc1430908248@nixpkgs.nixlore.dev>
In-Reply-To: <271503.rc1412698064@nixpkgs.nixlore.dev>
References: <271503@nixpkgs.nixlore.dev> <271503.rc1412698064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271503#discussion_r1430908248
X-GitHub-Login: natsukium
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

see https://nixos.org/manual/nixpkgs/stable/#var-meta-license
> If the license field is in the form of a list representation, then it means that parts of the package are licensed differently.
