From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux-rpi-6.6.31-stable_20240529-modules-shrunk
Date: Sat, 05 Oct 2024 11:12:13 +0000
Message-ID: <344963.c2395021971@nixpkgs.nixlore.dev>
In-Reply-To: <344963@nixpkgs.nixlore.dev>
References: <344963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344963#issuecomment-2395021971
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think detecting what TPM modules need to be loaded will need to be the task for `hardware-configuration.nix`
