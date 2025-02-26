From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/home-assistant: xiaomi_home ping core dumps cause of capset
Date: Wed, 26 Feb 2025 00:55:15 +0000
Message-ID: <383276.c2683624141@nixpkgs.nixlore.dev>
In-Reply-To: <383276@nixpkgs.nixlore.dev>
References: <383276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383276#issuecomment-2683624141
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant/core/blob/bd306abace66a43cd2c42c3be7cdfecc7a6962cf/homeassistant/components/ping/helpers.py#L88-L101 does not explain why `homeassistant_alerts` would cause this.

I don't see anything in the `homeassistent_alerts` component requiring the ping component.
