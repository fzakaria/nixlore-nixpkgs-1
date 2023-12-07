From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Thu, 07 Dec 2023 11:31:41 +0000
Message-ID: <272526.c1845178669@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-1845178669
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure, but it might be that the encoding libraries are actually not limited by the `ffmpeg` that `kdenlive` uses, but by `mlt`, which uses `ffmpeg` and not `ffmpeg-full`.

Yes, this seems to be the issue.
