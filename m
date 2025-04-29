From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.bluetooth-manager: init at 1.0.4
Date: Tue, 29 Apr 2025 08:23:08 +0000
Message-ID: <395876.rc2065773828@nixpkgs.nixlore.dev>
In-Reply-To: <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
References: <395876@nixpkgs.nixlore.dev> <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395876#discussion_r2065773828
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  passthru = {
> +    pythonPath = "resources/site-packages";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pulseaudioFull

no

adding this doesn't do what you think it does
