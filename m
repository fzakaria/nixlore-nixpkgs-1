From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sat, 03 Aug 2024 14:33:27 +0000
Message-ID: <331795.c2266735665@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2266735665
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My experience is that it speeds up large from‐scratch builds meaningfully. Probably not relevantly so in this case, but Make is janky in general. Ideally our CMake hook would just propagate Ninja by default.
