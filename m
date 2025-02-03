From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustdesk-server: Can not set ENV variables
Date: Mon, 03 Feb 2025 17:44:12 +0000
Message-ID: <366549.c2631662874@nixpkgs.nixlore.dev>
In-Reply-To: <366549@nixpkgs.nixlore.dev>
References: <366549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366549#issuecomment-2631662874
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sokai, this is not how you pass env variables to a systemd service, please take a look at the NixOS option `systemd.services.<name>.environment`.
