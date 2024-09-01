From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pysmi: 0.3.4 -> 1.4.4; python312Packages.pysnmp: 4.4.2 -> 6.2.2
Date: Sun, 01 Sep 2024 05:42:28 +0000
Message-ID: <328047.rc1739978915@nixpkgs.nixlore.dev>
In-Reply-To: <328047@nixpkgs.nixlore.dev>
References: <328047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328047#discussion_r1739978915
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -44,6 +44,7 @@
>      "numpy": "numpy_1",
>      "ollama-hass": "ollama",
>      "paho-mqtt": "paho-mqtt_1",
> +    "pysnmp-lextudio": "pysnmp",

Not needed anymore: https://github.com/NixOS/nixpkgs/pull/338722
