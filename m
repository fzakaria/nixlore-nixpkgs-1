From: "bakerboy448" <bakerboy448@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Wed, 21 May 2025 11:50:13 +0000
Message-ID: <384974.c2897657790@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2897657790
X-GitHub-Login: bakerboy448
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The linked repo appears to be a 2 year-old snapshot of the upstream ffmpeg repo, with no local changes, just that it's the currently-tested version

https://github.com/Servarr/FFMpegCore

Would be the other forked repo as well that has the changes for ffprobe...

And again - THERE ARE KNOWN AND CONFIRMED ISSUES WITH NOT USING THE SERVARR FFPROBE; specifically around DTS related audio detection.

Very strange to consciously and willingly creating known bugs and support issues.

That's fine - any and all NixOS will simply be sent to NixOS for support.
