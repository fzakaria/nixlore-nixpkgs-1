From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: 20.14.0 -> 20.15.0
Date: Mon, 01 Jul 2024 08:58:37 +0000
Message-ID: <321292.c2199607508@nixpkgs.nixlore.dev>
In-Reply-To: <321292@nixpkgs.nixlore.dev>
References: <321292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321292#issuecomment-2199607508
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You ticked that it builds on aarch64-darwin?  Before this update it won't build (#322145, [example hydra build](https://hydra.nixos.org/build/264605002)) and this update doesn't seem to fix that (tried locally).
