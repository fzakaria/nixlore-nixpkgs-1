From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pianoteq stopped working with Pipewire after upgrade to Nixos-23-11
Date: Sat, 30 Dec 2023 19:15:27 +0000
Message-ID: <277373.c1872586946@nixpkgs.nixlore.dev>
In-Reply-To: <277373@nixpkgs.nixlore.dev>
References: <277373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277373#issuecomment-1872586946
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never used Pipewire personally... I replaced my sound config with yours and I got no sound at all. Pavucontrol says "Establishing connection to PulseAudio. Please wait".
BTW https://wiki.nixos.org/wiki/PipeWire says to set `sound.enabled = false;` unlike your config... I tried that too and still got no sound :man_shrugging:
