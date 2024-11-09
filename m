From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Sat, 09 Nov 2024 00:50:41 +0000
Message-ID: <354396.c2465950546@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#issuecomment-2465950546
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think we should introduce yet more FFmpeg forks that will inevitably break when we update the FFmpeg derivation. The Hydra build failure looks related to FFmpeg 7.0, not 7.1, so if this is working with their FFmpeg 7.0 fork then I expect it would likely work with our FFmpeg 7.1.
