From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 15:12:39 +0000
Message-ID: <354936.c2466772263@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466772263
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, this is a good move. I'm going to test this on my instance of Jellyfin (w/ Intel iGPU). Ideally, I'd like to upgrade to 24.11 for Jellyfin 10.10.0 first (since jellyfin-ffmpeg v7+ requires it), but if we'd like to merge this soon, I can pull in Jellyfin from unstable.
