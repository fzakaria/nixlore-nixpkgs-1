From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: building a minimal variant unearths header issue in `libavutil/tests/pixelutils.c`
Date: Tue, 12 Nov 2024 01:39:29 +0000
Message-ID: <355077.c2469418135@nixpkgs.nixlore.dev>
In-Reply-To: <355077@nixpkgs.nixlore.dev>
References: <355077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355077#issuecomment-2469418135
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but I don't think either of us should therefore remove possible configurations A better solution IMHO is to find better ways to declare the constraints of each configuration option such that issues like these become impossible.
