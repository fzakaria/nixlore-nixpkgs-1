From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: 0.20.0 -> 0.21.0
Date: Tue, 24 Oct 2023 06:33:42 +0000
Message-ID: <262591.c1776610277@nixpkgs.nixlore.dev>
In-Reply-To: <262591@nixpkgs.nixlore.dev>
References: <262591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262591#issuecomment-1776610277
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like introducing `intel-media-sdk` breaks aarch64-linux https://logs.ofborg.org/?key=nixos/nixpkgs.262591&attempt_id=c3a350c1-d333-43d2-9ba8-80267f87f140.

sunshine 0.20.0 builds fine on aarch64-linux https://hydra.nixos.org/build/238598590
