From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackhole: init at 0.6.1
Date: Thu, 05 Jun 2025 10:10:41 +0000
Message-ID: <413992.rc2128480623@nixpkgs.nixlore.dev>
In-Reply-To: <413992.rc2128386576@nixpkgs.nixlore.dev>
References: <413992@nixpkgs.nixlore.dev> <413992.rc2128386576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413992#discussion_r2128480623
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

but it also confuses the user because blackhole could be a default of 256ch and homebrew separates them into separate aliases so the user doesn't get confused. example provided is here: https://github.com/ExistentialAudio/BlackHole/blob/8497ee78ecfc00375bee5b8883ac7c67eb961877/README.md?plain=1#L55-L57. I originally wanted to do something like what the apple sdk is doing e.g. splitting the different versions of sdks versions in this case for audio channels. I could not find a way I could do that without aliases or moving the packages somewhere else and then still proceeding to provide aliases and call the package. So therefore my choice was aliases. Also with the formatting issue I haven't rebased my branch. 


So I will convert this into draft for now until 1. rebased and 2. a way of using provided audio channels e.g. blackhole-2ch, blackhole-16ch, blackhole-64ch, blackhole-192ch, blackhole-256ch blackhole packages without a maintenance burden.
