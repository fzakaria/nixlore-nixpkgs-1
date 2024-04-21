From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Sun, 21 Apr 2024 11:18:44 +0000
Message-ID: <304751.c2068007854@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2068007854
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was that out-of-date versions started crashing. That's why I made the PR at https://github.com/NixOS/nixpkgs/pull/243786. That crash was reproducable on x86-64, and I'm not sure if it would reproduce on aarch64.

What I understand is that Vivaldi official changed from grabbing it from those Ubuntu deb files to using the snap. That snap no longer has the aarch64.
