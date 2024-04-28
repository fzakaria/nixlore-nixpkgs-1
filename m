From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: Unsupported video codec: libaom-av1
Date: Sun, 28 Apr 2024 22:54:54 +0000
Message-ID: <272526.c2081687109@nixpkgs.nixlore.dev>
In-Reply-To: <272526@nixpkgs.nixlore.dev>
References: <272526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272526#issuecomment-2081687109
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see that we are linking two versions of ffmpeg. -full and non-full.

So possibly what is happening is that when the other version was 4 it wasn't getting used, so full was. But now that both are 6 the wrong one happens to get used.
