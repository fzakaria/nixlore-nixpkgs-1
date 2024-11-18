From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Mon, 18 Nov 2024 04:26:59 +0000
Message-ID: <348447.c2481925308@nixpkgs.nixlore.dev>
In-Reply-To: <348447@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#issuecomment-2481925308
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 348447 --extra-nixpkgs-config '{ packageOverrides = pkgs: with pkgs; { stp = stp.override { stdenv = zigStdenv; }; }; }'` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- stp
