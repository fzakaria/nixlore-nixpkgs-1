From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: Fix building on Darwin
Date: Sun, 05 Jan 2025 03:04:48 +0000
Message-ID: <371045.c2571482601@nixpkgs.nixlore.dev>
In-Reply-To: <371045@nixpkgs.nixlore.dev>
References: <371045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371045#issuecomment-2571482601
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ @xokdvium @samueltardieu - I think https://github.com/NixOS/nixpkgs/pull/367395 broke building on Darwin and this is my attempt to fix it. If this looks reasonable, can someone add a label to backport this to 24.11? Thanks!
