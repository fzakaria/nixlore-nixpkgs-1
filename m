From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.solax_modbus: fix incompatibility with latest pymodbus version
Date: Sun, 11 May 2025 14:33:13 +0000
Message-ID: <406185.c2869902702@nixpkgs.nixlore.dev>
In-Reply-To: <406185@nixpkgs.nixlore.dev>
References: <406185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406185#issuecomment-2869902702
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homeassistant still pins 3.8.3, so they can't accept that change yet.

https://github.com/home-assistant/core/blob/dev/homeassistant/components/modbus/manifest.json
