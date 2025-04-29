From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.bluetooth-manager: init at 1.0.4
Date: Tue, 29 Apr 2025 08:27:30 +0000
Message-ID: <395876.rc2065780979@nixpkgs.nixlore.dev>
In-Reply-To: <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
References: <395876@nixpkgs.nixlore.dev> <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395876#discussion_r2065780979
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "wastis";
> +    repo = "BluetoothManager";
> +    rev = "1fc1d8ee764e3440e50317eb966e2e005fcd6873";
> +    hash = "sha256-mwiWpFa8RcbAljEuckeEFuQTe/yM+HFjNXJUlsIZuCc=";
> +  };
> +
> +  passthru = {
> +    pythonPath = "resources/site-packages";

this path doesn't exist so remove this please
