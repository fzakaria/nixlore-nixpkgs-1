From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_unifi_8.5.6_=E2=86=92_8.6.9?=
Date: Sun, 10 Nov 2024 18:26:44 +0000
Message-ID: <355028.c2466836968@nixpkgs.nixlore.dev>
In-Reply-To: <355028@nixpkgs.nixlore.dev>
References: <355028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355028#issuecomment-2466836968
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra does not build and cache mongodb from source due to its license. There is a binary available from upstream though, you can try this in your config (I haven't tested unifi with it):

`services.unifi.mongodbPackage = pkgs.mongodb-ce;`
