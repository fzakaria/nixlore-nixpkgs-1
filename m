From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.custom-sidebar: init at 10.2.0
Date: Wed, 04 Jun 2025 20:18:18 +0000
Message-ID: <414029.rc2127371203@nixpkgs.nixlore.dev>
In-Reply-To: <414029.patch.c912c0f3210d@nixpkgs.nixlore.dev>
References: <414029@nixpkgs.nixlore.dev> <414029.patch.c912c0f3210d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414029#discussion_r2127371203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  passthru.entrypoint = "custom-sidebar-yaml.js";
> +
> +  meta = with lib; {
> +    description = "Custom plugin that allows you to personalise the Home Assistant's sidebar per user or device basis";
> +    homepage = "https://elchininet.github.io/custom-sidebar";
> +    changelog = "https://github.com/elchininet/custom-sidebar/releases/tag/v${version}";

Give the github repo as the `downloadPage`, please.
