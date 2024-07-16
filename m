From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Tue, 16 Jul 2024 10:52:20 +0000
Message-ID: <326249.c2230599045@nixpkgs.nixlore.dev>
In-Reply-To: <326249@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2230599045
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a regression in once specific component; if it works on Linux, that's good enough for me. If darwin worked before this component broke, it should work again after it's fixed.
