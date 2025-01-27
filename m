From: "TymanWasTaken" <TymanWasTaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg cockpit: error enabling admin controls when using cockpit from a different machine within the same network
Date: Mon, 27 Jan 2025 20:48:38 +0000
Message-ID: <370118.c2616860569@nixpkgs.nixlore.dev>
In-Reply-To: <370118@nixpkgs.nixlore.dev>
References: <370118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370118#issuecomment-2616860569
X-GitHub-Login: TymanWasTaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also having this issue running on latest nixos-unstable. After searching around I found a few places mentioning using a `shell.override.json` to force cockpit to use pkexec instead of sudo, but it didn't seem to work as I still get instantly disconnected after pressing the "Limited Access" button.
