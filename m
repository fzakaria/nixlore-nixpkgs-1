From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Mon, 17 Feb 2025 00:05:48 +0000
Message-ID: <378966.rc1957450636@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1957380575@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1957380575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1957450636
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,150 @@
> [...]
> +            secretFile = pkgs.writeText "secret.txt" "wontbeused";
> +            homeserverUrl = "http://homeserver:8448";
> +            matrixRooms = [
> +              {
> +                receivers = [ "matrix" ];
> +                roomId = "!room_id:homeserver";
> +              }
> +            ]; # Not needed for matrix-alertmanager to start so use a fake one.

The updated comment is great, thank you.
