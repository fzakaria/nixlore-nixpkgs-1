From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: use caddyfile adapter by default with explicit configFile
Date: Thu, 07 Dec 2023 06:28:45 +0000
Message-ID: <272542.c1844724559@nixpkgs.nixlore.dev>
In-Reply-To: <272542@nixpkgs.nixlore.dev>
References: <272542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272542#issuecomment-1844724559
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we know when this regressed?

This has been discussed in https://github.com/NixOS/nixpkgs/issues/272532#issuecomment-1843746745.

It's not just a regression when switching to 23.11, but earlier, so it's probably ok to change the what users should set here.
