From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.uptime-kuma.settings.DATA_DIR is not defined as default value
Date: Wed, 18 Jun 2025 21:05:55 +0000
Message-ID: <324105.c2985689767@nixpkgs.nixlore.dev>
In-Reply-To: <324105@nixpkgs.nixlore.dev>
References: <324105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324105#issuecomment-2985689767
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardening of the systemd unit makes it basically impossible to use another data directory. I consider that the gains in security overweigh the loss in flexibility. If you really want to change the datadir you'd also have to override the hardening options of the systemd unit. I'll close this because I don't think there is anything that could be done here.
