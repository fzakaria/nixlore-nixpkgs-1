From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nanomq:_0.20.8_=E2=86=92_0.21.8?=
Date: Sun, 07 Jul 2024 16:46:20 +0000
Message-ID: <284345.c2212505539@nixpkgs.nixlore.dev>
In-Reply-To: <284345@nixpkgs.nixlore.dev>
References: <284345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284345#issuecomment-2212505539
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does actually look like websocket support might be properly broken - even given an updated paho-mqtt, the websocket functional tests give "connection refused" for everything.

We're going to have to decide whether we want to bump to a possibly partially broken nanomq or mark this with `knownVunerabilties`
