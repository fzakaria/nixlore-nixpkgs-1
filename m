From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Mon, 30 Sep 2024 07:00:27 +0000
Message-ID: <345381.c2382269434@nixpkgs.nixlore.dev>
In-Reply-To: <345381@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#issuecomment-2382269434
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is libburn a library essentially accomplishing the same, but with less license uncertainty? Or is some functionality limited to libdvdcss? Maybe there's some explanation upstream we can link to? 

In case it doesn't fully replace functionality, I'd propose adding the libdvdcss LD_PRELOAD in a fixupPhase, configurable by a enableLibdvdcss, which we can disable by default.
