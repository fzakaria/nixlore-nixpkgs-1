From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/alsa: kill sound.enable and friends with fire
Date: Mon, 15 Jul 2024 14:39:40 +0000
Message-ID: <326262.c2228666400@nixpkgs.nixlore.dev>
In-Reply-To: <326262@nixpkgs.nixlore.dev>
References: <326262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326262#issuecomment-2228666400
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (as they should, generally)

Forget about the actkbd which has very limited use. Why should people be removing this module from their configuration?
If you use ALSA you would like to have a single toggle to install alsa-utils, setup the udev rules to restore the card settings and maybe even a toggle for the OSS compatibility (it's useful for BSD programs or old games).
