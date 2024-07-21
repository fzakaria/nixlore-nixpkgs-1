From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/ollama: replace flawed sandboxing option
Date: Sun, 21 Jul 2024 00:53:42 +0000
Message-ID: <328713.c2241358724@nixpkgs.nixlore.dev>
In-Reply-To: <328713@nixpkgs.nixlore.dev>
References: <328713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328713#issuecomment-2241358724
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added hardening for the systemd unit on top and tested it with CPU and CUDA acceleration. Wondering how to set up ROCM, I have an RX5700 card accessible.
