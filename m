From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.pulseaudio.enable` defaults to false, but I get assertion error if I remove the explicitly-set option from configuration file.
Date: Wed, 06 Mar 2024 20:37:41 +0000
Message-ID: <261320.c1981740405@nixpkgs.nixlore.dev>
In-Reply-To: <261320@nixpkgs.nixlore.dev>
References: <261320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261320#issuecomment-1981740405
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we reopen this? It's a bit strange getting bitten by this when trying out GNOME, as far as I can tell nothing in the GNOME module relies on pulseaudio vs pipewire.
