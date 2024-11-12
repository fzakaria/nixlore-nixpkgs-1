From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: building a minimal variant unearths header issue in `libavutil/tests/pixelutils.c`
Date: Tue, 12 Nov 2024 01:49:24 +0000
Message-ID: <355077.c2469428163@nixpkgs.nixlore.dev>
In-Reply-To: <355077@nixpkgs.nixlore.dev>
References: <355077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355077#issuecomment-2469428163
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that those constraints will essentially grow unbounded ad‐hoc complexity because nobody is tracking them (because combinatorics make it essentially impossible to reliably track them). But you can patch up the cases you actually stumble upon, sure, and you know my opinion on all of this :)
