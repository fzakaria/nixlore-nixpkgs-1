From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: Fix default log file for http:// hostnames
Date: Tue, 07 Jan 2025 22:25:02 +0000
Message-ID: <371802.c2576344634@nixpkgs.nixlore.dev>
In-Reply-To: <371802@nixpkgs.nixlore.dev>
References: <371802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371802#issuecomment-2576344634
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny pointed me to the discussion in https://github.com/NixOS/nixpkgs/pull/309908 where it was pointed out that multiple space-separated hostnames are also allowed by Caddy. I added a fix and a test for that here as well.
