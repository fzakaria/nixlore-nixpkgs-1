From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: add option to autologin once per boot
Date: Thu, 11 Apr 2024 12:05:24 +0000
Message-ID: <286310.c2049548153@nixpkgs.nixlore.dev>
In-Reply-To: <286310@nixpkgs.nixlore.dev>
References: <286310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286310#issuecomment-2049548153
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This unfortunately broke Hydra due to a Nix bug (see https://github.com/NixOS/nix/pull/10456). Once the fix lands in nixpkgs and on Hydra builders, we can merge this again.
