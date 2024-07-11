From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_4, ffmpeg_5: add patch for CVE-2023-51794
Date: Thu, 11 Jul 2024 01:31:38 +0000
Message-ID: <325662.r2170700009@nixpkgs.nixlore.dev>
In-Reply-To: <325662@nixpkgs.nixlore.dev>
References: <325662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325662#pullrequestreview-2170700009
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Indeed, that's a regression present on staging.

Result of `nixpkgs-review pr 325662 --checkout commit` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- ffmpeg_4
- ffmpeg_4.bin (ffmpeg_4.bin.bin ,ffmpeg_4.bin.data ,ffmpeg_4.bin.dev ,ffmpeg_4.bin.doc ,ffmpeg_4.bin.lib ,ffmpeg_4.bin.man)
- ffmpeg_4.data (ffmpeg_4.data.bin ,ffmpeg_4.data.data ,ffmpeg_4.data.dev ,ffmpeg_4.data.doc ,ffmpeg_4.data.lib ,ffmpeg_4.data.man)
- ffmpeg_4.dev (ffmpeg_4.dev.bin ,ffmpeg_4.dev.data ,ffmpeg_4.dev.dev ,ffmpeg_4.dev.doc ,ffmpeg_4.dev.lib ,ffmpeg_4.dev.man)
- ffmpeg_4.doc (ffmpeg_4.doc.bin ,ffmpeg_4.doc.data ,ffmpeg_4.doc.dev ,ffmpeg_4.doc.doc ,ffmpeg_4.doc.lib ,ffmpeg_4.doc.man)
- ffmpeg_4.lib (ffmpeg_4.lib.bin ,ffmpeg_4.lib.data ,ffmpeg_4.lib.dev ,ffmpeg_4.lib.doc ,ffmpeg_4.lib.lib ,ffmpeg_4.lib.man)
- ffmpeg_4.man (ffmpeg_4.man.bin ,ffmpeg_4.man.data ,ffmpeg_4.man.dev ,ffmpeg_4.man.doc ,ffmpeg_4.man.lib ,ffmpeg_4.man.man)
- ffmpeg_5
- ffmpeg_5.bin (ffmpeg_5.bin.bin ,ffmpeg_5.bin.data ,ffmpeg_5.bin.dev ,ffmpeg_5.bin.doc ,ffmpeg_5.bin.lib ,ffmpeg_5.bin.man)
- ffmpeg_5.data (ffmpeg_5.data.bin ,ffmpeg_5.data.data ,ffmpeg_5.data.dev ,ffmpeg_5.data.doc ,ffmpeg_5.data.lib ,ffmpeg_5.data.man)
- ffmpeg_5.dev (ffmpeg_5.dev.bin ,ffmpeg_5.dev.data ,ffmpeg_5.dev.dev ,ffmpeg_5.dev.doc ,ffmpeg_5.dev.lib ,ffmpeg_5.dev.man)
- ffmpeg_5.doc (ffmpeg_5.doc.bin ,ffmpeg_5.doc.data ,ffmpeg_5.doc.dev ,ffmpeg_5.doc.doc ,ffmpeg_5.doc.lib ,ffmpeg_5.doc.man)
- ffmpeg_5.lib (ffmpeg_5.lib.bin ,ffmpeg_5.lib.data ,ffmpeg_5.lib.dev ,ffmpeg_5.lib.doc ,ffmpeg_5.lib.lib ,ffmpeg_5.lib.man)
- ffmpeg_5.man (ffmpeg_5.man.bin ,ffmpeg_5.man.data ,ffmpeg_5.man.dev ,ffmpeg_5.man.doc ,ffmpeg_5.man.lib ,ffmpeg_5.man.man)

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
