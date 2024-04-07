From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components: add a bunch of stuff
Date: Sun, 07 Apr 2024 09:50:58 +0000
Message-ID: <302272.rc1554886602@nixpkgs.nixlore.dev>
In-Reply-To: <302272.patch.27e3a0231b06@nixpkgs.nixlore.dev>
References: <302272@nixpkgs.nixlore.dev> <302272.patch.27e3a0231b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302272#discussion_r1554886602
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/yassi/default.nix b/pkgs/servers/home-assistant/custom-components/yassi/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "ha_samsung_soundbar";
> +    rev = version;
> +    hash = "sha256-htAUCQe8mpk+GFwxXkPVnWS0m3mZd2hUt+f4qES+W4U=";
> +  };
> +
> +  propagatedBuildInputs = [ pysmartthings ];
> +
> +  meta = with lib; {

changelog https://github.com/samuelspagl/ha_samsung_soundbar/releases/tag/0.3.0
