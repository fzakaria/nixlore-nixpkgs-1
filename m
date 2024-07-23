From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 20:15:26 +0000
Message-ID: <328422.c2246232852@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#issuecomment-2246232852
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy, re mpeg5/xevd#67, since I can't respond to a top-level review comment specifically. That's worked around with the disabling of the warnings, which is simpler and upstream might opt to go for explicit branching on the compiler like they did for Xeve so I don't really care about carrying that patch.

Still looking into the pkg-config problem but my builder is wimpy and since ffmpeg_7-full is the package displaying the issue it'll have to be for tomorrow.

If desirable I can drop the dropping of the `-lm` flag but my interest is piqued.
