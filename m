From: "OliverOffing" <OliverOffing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: udp-reverse-tunnel
Date: Wed, 01 May 2024 15:13:56 +0000
Message-ID: <308306.c2088613855@nixpkgs.nixlore.dev>
In-Reply-To: <308306@nixpkgs.nixlore.dev>
References: <308306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308306#issuecomment-2088613855
X-GitHub-Login: OliverOffing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides packaging the binary itself, ideally we'd have nix expressions for setting up the inside and outside services (i.e. `services.udp-reverse-tunnel`).
