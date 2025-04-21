From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.volvo_cars: init at 1.5.1
Date: Mon, 21 Apr 2025 16:52:00 +0000
Message-ID: <400542.rc2052707237@nixpkgs.nixlore.dev>
In-Reply-To: <400542.rc2052558912@nixpkgs.nixlore.dev>
References: <400542@nixpkgs.nixlore.dev> <400542.rc2052558912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400542#discussion_r2052707237
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "thomasddn";
> +    repo = "ha-volvo-cars";
> +    tag = "v${version}";
> +    hash = "sha256-UG/anp9ThEOQsRWraTayuyx6kS9r2vTH/8Bak4ZzYzo";
> +  };
> +
> +  dependencies = [ ];
> +

I forgot to remove it. Done.
