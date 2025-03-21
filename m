From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.lednetwf_ble: init at 0.0.14.2
Date: Fri, 21 Mar 2025 21:25:09 +0000
Message-ID: <391616.rc2008349773@nixpkgs.nixlore.dev>
In-Reply-To: <391616.patch.9b45dcfae4f6@nixpkgs.nixlore.dev>
References: <391616@nixpkgs.nixlore.dev> <391616.patch.9b45dcfae4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391616#discussion_r2008349773
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix b/pkgs/servers/home-assistant/custom-components/lednetwf_ble/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  dependencies = [
> +    bluetooth-sensor-state-data
> +    bleak-retry-connector
> +    bleak
> +
> +    ibeacon-ble
> +    led-ble

Why these two?
