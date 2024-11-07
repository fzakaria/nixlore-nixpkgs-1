From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: fix build with FFmpeg 7
Date: Thu, 07 Nov 2024 00:41:00 +0000
Message-ID: <354089.c2461088593@nixpkgs.nixlore.dev>
In-Reply-To: <354089@nixpkgs.nixlore.dev>
References: <354089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354089#issuecomment-2461088593
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If that’s the only FFmpeg 7 issue then we should just do a `substituteInPlace` for it.
