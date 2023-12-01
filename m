From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Fri, 01 Dec 2023 13:28:12 +0000
Message-ID: <271313.c1836119693@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1836119693
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned, changing the stdenv on x264 back to 11 doesn't help.

I misread. That’s why I deleted my comment. One change that just overriding wouldn’t fix is cctools-llvm. It uses a few extra things depending on the version. The most likely culprit (the assembler) would still be the clang-based one regardless.
