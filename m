From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg, ffmpeg_5: add patches for CVE-2024-31585, CVE-2024-31582 & CVE-2024-31578
Date: Sun, 12 May 2024 12:18:43 +0000
Message-ID: <310934.r2051366689@nixpkgs.nixlore.dev>
In-Reply-To: <310934@nixpkgs.nixlore.dev>
References: <310934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310934#pullrequestreview-2051366689
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and ran the affected ffmpeg's headless variant:

Result of `nixpkgs-review pr 310934` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built:

- ffmpeg_5-headless
- ffmpeg_5-headless.bin (ffmpeg_5-headless.bin.bin ,ffmpeg_5-headless.bin.data ,ffmpeg_5-headless.bin.dev ,ffmpeg_5-headless.bin.doc ,ffmpeg_5-headless.bin.lib ,ffmpeg_5-headless.bin.man)
- ffmpeg_5-headless.data (ffmpeg_5-headless.data.bin ,ffmpeg_5-headless.data.data ,ffmpeg_5-headless.data.dev ,ffmpeg_5-headless.data.doc ,ffmpeg_5-headless.data.lib ,ffmpeg_5-headless.data.man)
- ffmpeg_5-headless.dev (ffmpeg_5-headless.dev.bin ,ffmpeg_5-headless.dev.data ,ffmpeg_5-headless.dev.dev ,ffmpeg_5-headless.dev.doc ,ffmpeg_5-headless.dev.lib ,ffmpeg_5-headless.dev.man)
- ffmpeg_5-headless.doc (ffmpeg_5-headless.doc.bin ,ffmpeg_5-headless.doc.data ,ffmpeg_5-headless.doc.dev ,ffmpeg_5-headless.doc.doc ,ffmpeg_5-headless.doc.lib ,ffmpeg_5-headless.doc.man)
- ffmpeg_5-headless.lib (ffmpeg_5-headless.lib.bin ,ffmpeg_5-headless.lib.data ,ffmpeg_5-headless.lib.dev ,ffmpeg_5-headless.lib.doc ,ffmpeg_5-headless.lib.lib ,ffmpeg_5-headless.lib.man)
- ffmpeg_5-headless.man (ffmpeg_5-headless.man.bin ,ffmpeg_5-headless.man.data ,ffmpeg_5-headless.man.dev ,ffmpeg_5-headless.man.doc ,ffmpeg_5-headless.man.lib ,ffmpeg_5-headless.man.man)
- ffmpeg_6-headless
- ffmpeg_6-headless.bin (ffmpeg_6-headless.bin.bin ,ffmpeg_6-headless.bin.data ,ffmpeg_6-headless.bin.dev ,ffmpeg_6-headless.bin.doc ,ffmpeg_6-headless.bin.lib ,ffmpeg_6-headless.bin.man)
- ffmpeg_6-headless.data (ffmpeg_6-headless.data.bin ,ffmpeg_6-headless.data.data ,ffmpeg_6-headless.data.dev ,ffmpeg_6-headless.data.doc ,ffmpeg_6-headless.data.lib ,ffmpeg_6-headless.data.man)
- ffmpeg_6-headless.dev (ffmpeg_6-headless.dev.bin ,ffmpeg_6-headless.dev.data ,ffmpeg_6-headless.dev.dev ,ffmpeg_6-headless.dev.doc ,ffmpeg_6-headless.dev.lib ,ffmpeg_6-headless.dev.man)
- ffmpeg_6-headless.doc (ffmpeg_6-headless.doc.bin ,ffmpeg_6-headless.doc.data ,ffmpeg_6-headless.doc.dev ,ffmpeg_6-headless.doc.doc ,ffmpeg_6-headless.doc.lib ,ffmpeg_6-headless.doc.man)
- ffmpeg_6-headless.lib (ffmpeg_6-headless.lib.bin ,ffmpeg_6-headless.lib.data ,ffmpeg_6-headless.lib.dev ,ffmpeg_6-headless.lib.doc ,ffmpeg_6-headless.lib.lib ,ffmpeg_6-headless.lib.man)
- ffmpeg_6-headless.man (ffmpeg_6-headless.man.bin ,ffmpeg_6-headless.man.data ,ffmpeg_6-headless.man.dev ,ffmpeg_6-headless.man.doc ,ffmpeg_6-headless.man.lib ,ffmpeg_6-headless.man.man)

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
