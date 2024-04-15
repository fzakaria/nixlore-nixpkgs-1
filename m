From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7: dvd reading support
Date: Mon, 15 Apr 2024 16:17:14 +0000
Message-ID: <304183.r2001543811@nixpkgs.nixlore.dev>
In-Reply-To: <304183@nixpkgs.nixlore.dev>
References: <304183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304183#pullrequestreview-2001543811
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me now. Tested extracting a title from an ISO and it worked just fine.

Result of `nixpkgs-review pr 304183` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 tests built:

- ffmpeg_7-full.passthru.tests.pkg-config
- ffmpeg_7-headless.passthru.tests.pkg-config
- ffmpeg_7.passthru.tests.pkg-config

  21 packages built:

- ffmpeg_7
- ffmpeg_7-full
- ffmpeg_7-full.bin (ffmpeg_7-full.bin.bin ,ffmpeg_7-full.bin.data ,ffmpeg_7-full.bin.dev ,ffmpeg_7-full.bin.doc ,ffmpeg_7-full.bin.lib ,ffmpeg_7-full.bin.man)
- ffmpeg_7-full.data (ffmpeg_7-full.data.bin ,ffmpeg_7-full.data.data ,ffmpeg_7-full.data.dev ,ffmpeg_7-full.data.doc ,ffmpeg_7-full.data.lib ,ffmpeg_7-full.data.man)
- ffmpeg_7-full.dev (ffmpeg_7-full.dev.bin ,ffmpeg_7-full.dev.data ,ffmpeg_7-full.dev.dev ,ffmpeg_7-full.dev.doc ,ffmpeg_7-full.dev.lib ,ffmpeg_7-full.dev.man)
- ffmpeg_7-full.doc (ffmpeg_7-full.doc.bin ,ffmpeg_7-full.doc.data ,ffmpeg_7-full.doc.dev ,ffmpeg_7-full.doc.doc ,ffmpeg_7-full.doc.lib ,ffmpeg_7-full.doc.man)
- ffmpeg_7-full.lib (ffmpeg_7-full.lib.bin ,ffmpeg_7-full.lib.data ,ffmpeg_7-full.lib.dev ,ffmpeg_7-full.lib.doc ,ffmpeg_7-full.lib.lib ,ffmpeg_7-full.lib.man)
- ffmpeg_7-full.man (ffmpeg_7-full.man.bin ,ffmpeg_7-full.man.data ,ffmpeg_7-full.man.dev ,ffmpeg_7-full.man.doc ,ffmpeg_7-full.man.lib ,ffmpeg_7-full.man.man)
- ffmpeg_7-headless
- ffmpeg_7-headless.bin (ffmpeg_7-headless.bin.bin ,ffmpeg_7-headless.bin.data ,ffmpeg_7-headless.bin.dev ,ffmpeg_7-headless.bin.doc ,ffmpeg_7-headless.bin.lib ,ffmpeg_7-headless.bin.man)
- ffmpeg_7-headless.data (ffmpeg_7-headless.data.bin ,ffmpeg_7-headless.data.data ,ffmpeg_7-headless.data.dev ,ffmpeg_7-headless.data.doc ,ffmpeg_7-headless.data.lib ,ffmpeg_7-headless.data.man)
- ffmpeg_7-headless.dev (ffmpeg_7-headless.dev.bin ,ffmpeg_7-headless.dev.data ,ffmpeg_7-headless.dev.dev ,ffmpeg_7-headless.dev.doc ,ffmpeg_7-headless.dev.lib ,ffmpeg_7-headless.dev.man)
- ffmpeg_7-headless.doc (ffmpeg_7-headless.doc.bin ,ffmpeg_7-headless.doc.data ,ffmpeg_7-headless.doc.dev ,ffmpeg_7-headless.doc.doc ,ffmpeg_7-headless.doc.lib ,ffmpeg_7-headless.doc.man)
- ffmpeg_7-headless.lib (ffmpeg_7-headless.lib.bin ,ffmpeg_7-headless.lib.data ,ffmpeg_7-headless.lib.dev ,ffmpeg_7-headless.lib.doc ,ffmpeg_7-headless.lib.lib ,ffmpeg_7-headless.lib.man)
- ffmpeg_7-headless.man (ffmpeg_7-headless.man.bin ,ffmpeg_7-headless.man.data ,ffmpeg_7-headless.man.dev ,ffmpeg_7-headless.man.doc ,ffmpeg_7-headless.man.lib ,ffmpeg_7-headless.man.man)
- ffmpeg_7.bin (ffmpeg_7.bin.bin ,ffmpeg_7.bin.data ,ffmpeg_7.bin.dev ,ffmpeg_7.bin.doc ,ffmpeg_7.bin.lib ,ffmpeg_7.bin.man)
- ffmpeg_7.data (ffmpeg_7.data.bin ,ffmpeg_7.data.data ,ffmpeg_7.data.dev ,ffmpeg_7.data.doc ,ffmpeg_7.data.lib ,ffmpeg_7.data.man)
- ffmpeg_7.dev (ffmpeg_7.dev.bin ,ffmpeg_7.dev.data ,ffmpeg_7.dev.dev ,ffmpeg_7.dev.doc ,ffmpeg_7.dev.lib ,ffmpeg_7.dev.man)
- ffmpeg_7.doc (ffmpeg_7.doc.bin ,ffmpeg_7.doc.data ,ffmpeg_7.doc.dev ,ffmpeg_7.doc.doc ,ffmpeg_7.doc.lib ,ffmpeg_7.doc.man)
- ffmpeg_7.lib (ffmpeg_7.lib.bin ,ffmpeg_7.lib.data ,ffmpeg_7.lib.dev ,ffmpeg_7.lib.doc ,ffmpeg_7.lib.lib ,ffmpeg_7.lib.man)
- ffmpeg_7.man (ffmpeg_7.man.bin ,ffmpeg_7.man.data ,ffmpeg_7.man.dev ,ffmpeg_7.man.doc ,ffmpeg_7.man.lib ,ffmpeg_7.man.man)

Reviewed-by: B4dM4n <B4dM4n@users.noreply.github.com>
