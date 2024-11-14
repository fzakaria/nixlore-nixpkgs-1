From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Thu, 14 Nov 2024 17:16:06 +0000
Message-ID: <339533.rc1842615697@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1842565399@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1842565399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1842615697
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cato-client/package.nix b/pkgs/by-name/ca/cato-client/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mv usr/sbin/* $out/bin
> +    mv usr/bin/* $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Cato Client is a lightweight agent that provides secure zero-trust access to resources everywhere";

That blurb is from their website. If we're making up our own description, I think we can do better. Namely mention the fact that this is the VPN client, rather than the other project named "cato"
