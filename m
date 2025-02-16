From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: droidcam-obs
Date: Sun, 16 Feb 2025 13:28:55 +0000
Message-ID: <382509.c2661433316@nixpkgs.nixlore.dev>
In-Reply-To: <382509@nixpkgs.nixlore.dev>
References: <382509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382509#issuecomment-2661433316
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/382559

Looks like the library is still missing. I think https://github.com/obsproject/obs-studio/commit/a1ba3247c6a46909cdeac764f2eb017be7976d06 might be related, since obs-ffmpeg-compat.h is missing in the `obs-studio` build. I'll try again when obs-studio build hits unstable.

https://nixpk.gs/pr-tracker.html?pr=369193
