From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.bluetooth-manager: init at 1.0.4
Date: Tue, 29 Apr 2025 08:26:45 +0000
Message-ID: <395876.rc2065779412@nixpkgs.nixlore.dev>
In-Reply-To: <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
References: <395876@nixpkgs.nixlore.dev> <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395876#discussion_r2065779412
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "bluetooth-manager";
> +  namespace = "script.bluetooth.man";
> +  version = "1.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "wastis";
> +    repo = "BluetoothManager";
> +    rev = "1fc1d8ee764e3440e50317eb966e2e005fcd6873";

i prefer you use the `v1.0.4` tag
