From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 09:49:47 +0000
Message-ID: <302272.rc1554886425@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.677c939dd2f0@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.677c939dd2f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554886425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/default.nix b/pkgs/servers/home-assistant/custom-components/midea-air-appliances-lan/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "homeassistant-midea-air-appliances-lan";
> +    rev = "v${version}";
> +    hash = "sha256-CNvtpC7g0XR+cNDV9sMWc3sRLsy4bXFSDvkP+I7W1Gc=";
> +  };
> +
> +  propagatedBuildInputs = [ midea-beautiful-air ];
> +
> +  meta = with lib; {

changelog https://github.com/nbogojevic/homeassistant-midea-air-appliances-lan/releases/tag/v0.9.2
