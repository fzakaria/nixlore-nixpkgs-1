From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_aitrack_0.6.5_=E2=86=92_0.7.1?=
Date: Fri, 28 Nov 2025 15:34:40 +0000
Message-ID: <415082.c3589735930@nixpkgs.nixlore.dev>
In-Reply-To: <415082@nixpkgs.nixlore.dev>
References: <415082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415082#issuecomment-3589735930
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.
Nixpkgs uses a different source than the upstream. I think the last release is 0.6.5 on that repo and it's unmaintained.  
upstream repo: https://github.com/AIRLegend/aitrack
nixpkgs source: https://github.com/mdk97/aitrack-linux

There's another [fork](https://github.com/franzitrone/aitrack) that adds linux support. I tried it but it crashes for me. https://github.com/NixOS/nixpkgs/pull/465964

> There is currently no alternative to aitrack available on NixOS, right?

Do you know any alternatives to aitrack in general?
Opentrack has a neuralnet tracker now. but I haven't used it yet.
