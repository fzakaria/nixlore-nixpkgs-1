From: "RealTirex" <RealTirex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: wait until service is ready
Date: Thu, 19 Dec 2024 23:12:01 +0000
Message-ID: <344246.c2555933016@nixpkgs.nixlore.dev>
In-Reply-To: <344246@nixpkgs.nixlore.dev>
References: <344246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344246#issuecomment-2555933016
X-GitHub-Login: RealTirex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens if you change influxdbHost from http to https?

`Error: Get "https://localhost:8086/health": x509: certificate is valid for *.influx.domain.com, influx.domain.com, not localhost`
