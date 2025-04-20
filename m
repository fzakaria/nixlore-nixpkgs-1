From: "evilwombat" <evilwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone-dongle driver is not loading
Date: Sun, 20 Apr 2025 13:12:14 +0000
Message-ID: <308028.c2817164409@nixpkgs.nixlore.dev>
In-Reply-To: <308028@nixpkgs.nixlore.dev>
References: <308028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308028#issuecomment-2817164409
X-GitHub-Login: evilwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, no idea how to use nix, but the (maintained) version of 'xone' how has proper support for loading the correct firmware file based on the dongle version. I suggest installing from master, here: https://github.com/dlundqvist/xone
You will need to re-run the firmware install script as well, from this version.
