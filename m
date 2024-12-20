From: "RealTirex" <RealTirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: wait until service is ready
Date: Fri, 20 Dec 2024 15:23:55 +0000
Message-ID: <344246.c2557214059@nixpkgs.nixlore.dev>
In-Reply-To: <344246@nixpkgs.nixlore.dev>
References: <344246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344246#issuecomment-2557214059
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And what if you change "localhost" to any of those valid domains?

It's working. Return correct status, but if you using valid domain you trying to connect (usually) with server public IP. Unfortunately, it may not be possible to get a connection in some cases.
