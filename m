From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add librist
Date: Mon, 04 Nov 2024 00:08:29 +0000
Message-ID: <353473.c2453632647@nixpkgs.nixlore.dev>
In-Reply-To: <353473@nixpkgs.nixlore.dev>
References: <353473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353473#issuecomment-2453632647
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, OBS supports RIST. I don’t know if it’s The Future of Streaming (I remember hearing about some up‐and‐coming protocol recently that was meant to be, and it *may* have been RIST), but it’s definitely not irrelevant. Arch do not compile their FFmpeg with RIST support, but Fedora do. I do not know how mature FFmpeg’s RIST support is, or the code quality of the `librist` library, but I certainly think it would be reasonable in principle to enable this.
