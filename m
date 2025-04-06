From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.yandex-station: init at 3.18.3
Date: Sun, 06 Apr 2025 13:48:38 +0000
Message-ID: <390463.rc2030157975@nixpkgs.nixlore.dev>
In-Reply-To: <390463.patch.9d47249c616e@nixpkgs.nixlore.dev>
References: <390463@nixpkgs.nixlore.dev> <390463.patch.9d47249c616e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390463#discussion_r2030157975
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix b/pkgs/servers/home-assistant/custom-components/yandex-station/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-l8DsL8g6K8/SjCIk7rjfQSk4iRsKBoGgzJpy7UhxQ7o=";
> +  };
> +  dependencies = [
> +    zeroconf
> +  ];
> +  meta = {
> +    description = "Управление Яндекс.Станцией и другими устройствами умного дома с Алисой из Home Assistant";

Please use English here.
