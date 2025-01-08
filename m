From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.74.6 -> 2.77.3
Date: Wed, 08 Jan 2025 11:50:28 +0000
Message-ID: <368503.r2536938326@nixpkgs.nixlore.dev>
In-Reply-To: <368503@nixpkgs.nixlore.dev>
References: <368503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368503#pullrequestreview-2536938326
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Other than the csound failure, this looks good to me, and it works.

--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
magnetophonDSP.ConstantDetuneChorus

1 package failed to build:
faust2csound

26 packages built:
faust faust2alqt faust2alsa faust2firefox faust2jack faust2jackrust faust2jaqt faust2ladspa faust2lv2 faust2sc faustPhysicalModeling faustlive guitarix kapitonov-plugins-pack magnetophonDSP.CharacterCompressor magnetophonDSP.CompBus magnetophonDSP.LazyLimiter magnetophonDSP.MBdistortion magnetophonDSP.RhythmDelay magnetophonDSP.VoiceOfFaust magnetophonDSP.faustCompressors magnetophonDSP.pluginUtils magnetophonDSP.shelfMultiBand mooSpace open-music-kontrollers.mephisto tambura

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
