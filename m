From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 31 Jan 2025 22:13:01 +0000
Message-ID: <374944.c2628487578@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2628487578
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;dr We're getting burned by code signing

So:
1. It was working at 0.45.5
2. It's not working at 0.45.6 and 0.45.7 (executable binary isn't being seen as executable)
3. The creation/modification dates are being lost and this also breaks code signing.

The pragmatic fix may be to allow unsigned binaries, but I'm still investigating.
