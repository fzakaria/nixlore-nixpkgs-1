From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: use impure native optimizations
Date: Fri, 22 Nov 2024 16:00:41 +0000
Message-ID: <358174.c2494097045@nixpkgs.nixlore.dev>
In-Reply-To: <358174@nixpkgs.nixlore.dev>
References: <358174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358174#issuecomment-2494097045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what you can try: build the package with optimizations enabled (by some other means, maybe a configure flag) and check whether it can also run on older CPUs (try a VM). Some packages still add runtime checks, even if you enable avx etc.
