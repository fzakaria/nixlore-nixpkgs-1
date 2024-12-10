From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] megacmd: add ffmpeg and freeimage support; add darwin support
Date: Tue, 10 Dec 2024 18:49:40 +0000
Message-ID: <362308.c2532608370@nixpkgs.nixlore.dev>
In-Reply-To: <362308@nixpkgs.nixlore.dev>
References: <362308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362308#issuecomment-2532608370
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FFmpeg is for [video preview/thumbnail generation](https://github.com/meganz/MEGAcmd/blob/d0a1e8e2c7d70fd951ef47d2d92243a65f0bb6eb/build/cmake/preferred-ports-megacmd.txt#L37), and FreeImage is for [image preview/thumbnail generation](https://github.com/meganz/MEGAcmd/blob/d0a1e8e2c7d70fd951ef47d2d92243a65f0bb6eb/build/cmake/preferred-ports-megacmd.txt#L40). Don't know how these features are relevant to a CLI app but there they are.
