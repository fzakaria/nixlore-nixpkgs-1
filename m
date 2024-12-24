From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Tue, 24 Dec 2024 08:23:16 +0000
Message-ID: <307462.c2560825471@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2560825471
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@themg95 For now, can you remove the input for `erosanix` and both `networking.wireguard.enable` and the `services.protonvpn`? Install the `protonvpn-gui` package as a normal package and give it a try to see if it works.
