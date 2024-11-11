From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: building a minimal variant unearths header issue in `libavutil/tests/pixelutils.c`
Date: Mon, 11 Nov 2024 22:03:29 +0000
Message-ID: <355077.c2469150726@nixpkgs.nixlore.dev>
In-Reply-To: <355077@nixpkgs.nixlore.dev>
References: <355077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355077#issuecomment-2469150726
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like it's running the tests for `pixelutils` when `avutil` is enabled even though `pixelutils` is disabled.
