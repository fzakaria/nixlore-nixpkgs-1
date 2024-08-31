From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: ffmpeg_6 -> ffmpeg_7
Date: Sat, 31 Aug 2024 20:15:18 +0000
Message-ID: <337855.c2323033399@nixpkgs.nixlore.dev>
In-Reply-To: <337855@nixpkgs.nixlore.dev>
References: <337855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337855#issuecomment-2323033399
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @trofi!

It’s around ~7400 rebuilds on `aarch64-linux` after removing unsupported packages 🫠 I’ll leave it running for a while to catch any early failures high up the dependency tree, but this is probably going to have to be one mostly for Hydra on `staging-next`.
