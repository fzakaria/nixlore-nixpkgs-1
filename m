From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.pulseaudio.enable` defaults to false, but I get assertion error if I remove the explicitly-set option from configuration file.
Date: Tue, 17 Oct 2023 03:29:01 +0000
Message-ID: <261320.c1765606147@nixpkgs.nixlore.dev>
In-Reply-To: <261320@nixpkgs.nixlore.dev>
References: <261320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261320#issuecomment-1765606147
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I'm on GNOME, I'm assuming that `nixos/modules/services/x11/desktop-managers/gnome.nix` is enabling this. But wouldn't it be for the best to switch to pipewire?
