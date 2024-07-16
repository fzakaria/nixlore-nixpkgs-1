From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt-explorer: init at 0.4.0-beta.6
Date: Tue, 16 Jul 2024 17:05:53 +0000
Message-ID: <323143.rc1679771034@nixpkgs.nixlore.dev>
In-Reply-To: <323143@nixpkgs.nixlore.dev>
References: <323143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323143#discussion_r1679771034
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/MQTT-Explorer/package.nix b/pkgs/by-name/mq/MQTT-Explorer/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "An all-round MQTT client that provides a structured topic overview";
> +    homepage = "https://github.com/thomasnordquist/MQTT-Explorer";
> +    changelog = "https://github.com/thomasnordquist/MQTT-Explorer/releases/tag/v${version}";
> +    license = licenses.cc-by-nc-nd-40;

Upstream states "CC-BY-ND-4.0" (https://github.com/thomasnordquist/MQTT-Explorer/blob/03ba43038cb43d267371f36d46d0ce8769dd1072/package.json#L77C15-L77C27), but there is no `cc-by-nd-40` one in licenses, perhaps it should be added.
