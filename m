From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt2prometheus: init at 0.1.7, nixos/mqtt2prometheus: init
Date: Wed, 11 Dec 2024 22:27:20 +0000
Message-ID: <284258.c2537331169@nixpkgs.nixlore.dev>
In-Reply-To: <284258@nixpkgs.nixlore.dev>
References: <284258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284258#issuecomment-2537331169
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm dropping this PR. I replaced my usage of mqtt2prometheus with Vector (which I already use for other purposes) with a VRL transform stage processing the log entries of my Zigbee2MQTT instance.
