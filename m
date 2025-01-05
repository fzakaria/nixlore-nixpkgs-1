From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontsdir: fix cross
Date: Sun, 05 Jan 2025 18:06:15 +0000
Message-ID: <371049.c2571706817@nixpkgs.nixlore.dev>
In-Reply-To: <371049@nixpkgs.nixlore.dev>
References: <371049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371049#issuecomment-2571706817
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, your reproducer works. It seems the culprit is something with passing through `pkgs` vs the `nixpkgs` options is changing the behavior.
