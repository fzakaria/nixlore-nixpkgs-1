From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis: unbreak
Date: Sat, 19 Apr 2025 14:42:58 +0000
Message-ID: <392102.c2816734725@nixpkgs.nixlore.dev>
In-Reply-To: <392102@nixpkgs.nixlore.dev>
References: <392102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392102#issuecomment-2816734725
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux was broken by gcc14 https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.elvis.x86_64-linux, but darwin has been broken for a long time, https://hydra.nixos.org/job/nixpkgs/trunk/elvis.x86_64-darwin and i assume `-Wimplicit-function-declaration` could be the tip of the iceberg, hence in scope for a separate PR
