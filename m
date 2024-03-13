From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freepats: 20060219 -> 20221026
Date: Wed, 13 Mar 2024 19:32:42 +0000
Message-ID: <295680.c1995508368@nixpkgs.nixlore.dev>
In-Reply-To: <295680@nixpkgs.nixlore.dev>
References: <295680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295680#issuecomment-1995508368
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://freepats.zenvoid.org/SoundSets/general-midi.html:
* 20060219 is a legacy version
* 20221026 is newer but says is incomplete. Moreover, the archive has a different format than the legacy one that does not seem to have the files [required by dependencies](https://github.com/NixOS/nixpkgs/blob/3da5fc88175de12e6a77b8bf6435cc0fcb904062/pkgs/development/libraries/wildmidi/default.nix#L45-L46).

Maybe we can package both versions.
