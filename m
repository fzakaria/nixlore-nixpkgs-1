From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: building a minimal variant unearths header issue in `libavutil/tests/pixelutils.c`
Date: Mon, 11 Nov 2024 22:11:51 +0000
Message-ID: <355077.c2469174158@nixpkgs.nixlore.dev>
In-Reply-To: <355077@nixpkgs.nixlore.dev>
References: <355077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355077#issuecomment-2469174158
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like just a symptom of “combinatorial explosions of feature argument states are impossible to reliably keep working” applying to upstream FFmpeg as much as it applies downstream to us, right?
