From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.deutschebahn: init at 3.0.3
Date: Thu, 29 Aug 2024 14:23:54 +0000
Message-ID: <338192.rc1736329831@nixpkgs.nixlore.dev>
In-Reply-To: <338192.patch.495ef00a952c@nixpkgs.nixlore.dev>
References: <338192@nixpkgs.nixlore.dev> <338192.patch.495ef00a952c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338192#discussion_r1736329831
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/deutschebahn/default.nix b/pkgs/servers/home-assistant/custom-components/deutschebahn/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    schiene
> +  ];
> +
> +  meta = with lib; {
> +    description = "Unofficial HA DB Integration, due to removal as of Home Assistant 2022.11";
> +    homepage = "https://github.com/FaserF/deutschebahn";

https://github.com/FaserF/ha-deutschebahn
