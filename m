From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Wed, 10 Jul 2024 07:07:49 +0000
Message-ID: <325824.rc1671731360@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1671711824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1671711824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1671731360
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Web client for Ente Photos";
> +    homepage = "https://ente.io/";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ surfaceflinger pinpox ];
> +    mainProgram = "web";
> +    platforms = platforms.linux;

Are you refering to the license here? It is agpl3 as per the github page: https://github.com/ente-io/ente
