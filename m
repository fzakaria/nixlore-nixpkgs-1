From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Sun, 28 Apr 2024 22:46:17 +0000
Message-ID: <272526.c2081685059@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-2081685059
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So before this change `mlt` depends on both ffmpeg 4 and 6. After this change only 6 is in the dependency graph. Maybe 4 was somehow being used and that is needed for `libaom-av1` to work?
