From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: init at 0.13.147
Date: Mon, 22 Jul 2024 14:17:36 +0000
Message-ID: <329121.c2243078677@nixpkgs.nixlore.dev>
In-Reply-To: <329121@nixpkgs.nixlore.dev>
References: <329121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329121#issuecomment-2243078677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom components are just dropped into `/var/lib/hass/custom_components` by the module. There is no connection that I can see, that would tie them together.

If you overwrote home-assistant in an overlay you'd have to rebuild the components, if included, but other than that? Even setting `services.home-assistant.package` should not affect this.
