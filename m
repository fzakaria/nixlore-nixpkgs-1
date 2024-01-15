From: "meutraa" <meutraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Mon, 15 Jan 2024 23:41:48 +0000
Message-ID: <264087.c1892877375@nixpkgs.nixlore.dev>
In-Reply-To: <264087@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#issuecomment-1892877375
X-GitHub-Login: meutraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not having much luck testing this. Devices report in android that something went wrong when commissioning, but matter-server logs show them succeeding. Then I get the device resubscribing every few seconds. Adding a second device something gets confused and home-assistant only reports one device that toggles both devices.
