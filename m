From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chirpstack-concentratord: init at 4.4.2
Date: Thu, 14 Nov 2024 02:48:05 +0000
Message-ID: <353921.rc1841489565@nixpkgs.nixlore.dev>
In-Reply-To: <353921.patch.430bc942dae9@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev> <353921.patch.430bc942dae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921#discussion_r1841489565
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Concentrator HAL daemon for LoRa gateways";
> +    homepage = "https://www.chirpstack.io/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.stv0g ];
> +    platforms = [ "aarch64-linux" ];

Why is this only available on aarch64-linux?
