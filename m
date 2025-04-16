From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install the official IVPN Desktop app
Date: Wed, 16 Apr 2025 17:12:29 +0000
Message-ID: <337129.c2810208595@nixpkgs.nixlore.dev>
In-Reply-To: <337129@nixpkgs.nixlore.dev>
References: <337129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337129#issuecomment-2810208595
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks. So we should enable the service `services.ivpn.enable = true` and install the `ivpn-ui` package and all should be fine right :) ?
