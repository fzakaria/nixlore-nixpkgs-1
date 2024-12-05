From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: only build with openmp when stdenv isClang
Date: Thu, 05 Dec 2024 13:02:00 +0000
Message-ID: <347729.c2520266673@nixpkgs.nixlore.dev>
In-Reply-To: <347729@nixpkgs.nixlore.dev>
References: <347729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347729#issuecomment-2520266673
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile error looks like https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=227339.
Please investigate whether this is the same issue (`-mno-sse2` etc. flags passed incorrectly) or different.
