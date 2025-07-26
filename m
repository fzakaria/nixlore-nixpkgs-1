From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Sat, 26 Jul 2025 15:10:02 +0000
Message-ID: <422479.rc2233028918@nixpkgs.nixlore.dev>
In-Reply-To: <422479.rc2232865862@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.rc2232865862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2233028918
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/miraie/package.nix b/pkgs/servers/home-assistant/custom-components/miraie/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    miraie-ac
> +    aiomqtt
> +  ];
> +
> +  pythonRemoveDeps = [ "asyncio" ];
> +
> +

I'm still getting the same error with this option.
