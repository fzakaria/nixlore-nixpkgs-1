From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 8.3.3 -> 9.1.0
Date: Sun, 16 Nov 2025 01:58:11 +0000
Message-ID: <418459.c3537359464@nixpkgs.nixlore.dev>
In-Reply-To: <418459@nixpkgs.nixlore.dev>
References: <418459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418459#issuecomment-3537359464
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current onlyoffice and rabbitmq on nixos-unstable are incompatible.
Cause: https://github.com/amqp-node/amqplib/issues/791
The nodejs ampq lib is being updated with this onlyoffice release.
