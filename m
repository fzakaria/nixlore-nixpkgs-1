From: "binarydigitz01" <binarydigitz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-websocket: init at 0.2.0
Date: Wed, 12 Feb 2025 16:37:01 +0000
Message-ID: <381168.rc1953027120@nixpkgs.nixlore.dev>
In-Reply-To: <381168.rc1952665122@nixpkgs.nixlore.dev>
References: <381168@nixpkgs.nixlore.dev> <381168.rc1952665122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381168#discussion_r1953027120
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
> +
> +  meta = {
> +    description = "Provides an implementation of the WebSocket protocol in Guile";
> +    homepage = "https://dthompson.us/projects/guile-websocket.html";
> +    license = lib.licenses.lgpl3Plus;
> +    maintainers = with lib.maintainers; [ ethancedwards8 ];

Nope that was an accident, i fixed it now
