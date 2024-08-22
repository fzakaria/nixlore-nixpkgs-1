From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add upstream patch for FFmpeg 6
Date: Thu, 22 Aug 2024 13:50:00 +0000
Message-ID: <336187.c2304726229@nixpkgs.nixlore.dev>
In-Reply-To: <336187@nixpkgs.nixlore.dev>
References: <336187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336187#issuecomment-2304726229
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because upstream have their own hacked up FFmpeg and the emulator is often broken with the system one and they don’t support it and are trying to rip out the FFmpeg code entirely in favour of their own stuff. That seems like a distinct discussion from whether to get it off FFmpeg 4.

If you want to get rid of vendored FFmpegs, I’d suggest starting with Chromium (I did some work there for Qt WebEngine that would be useful).
