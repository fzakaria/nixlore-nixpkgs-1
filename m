From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Sun, 28 Apr 2024 23:22:02 +0000
Message-ID: <272526.c2081695414@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-2081695414
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created https://github.com/NixOS/nixpkgs/pull/307581 to propagate the ffmpeg version through `mlt`.

I don't know if this fix is the most maintainable solution, but it solves this problem and doesn't harm maintainability.
