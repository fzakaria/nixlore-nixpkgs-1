From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aalib: fix pkgs.LLVM build
Date: Wed, 30 Jul 2025 04:29:35 +0000
Message-ID: <413138.c3134815703@nixpkgs.nixlore.dev>
In-Reply-To: <413138@nixpkgs.nixlore.dev>
References: <413138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413138#issuecomment-3134815703
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and confirmed package is building. Too many rebuilds to do a full test but a header change should be fine. Confirmed `gimp` & `mplayer` work fine (Unable to test with `pkgsLLVM` due to other deps failing to build).
