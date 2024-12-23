From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: pin ffmpeg to 4.x to fix VAAPI
Date: Mon, 23 Dec 2024 07:51:02 +0000
Message-ID: <367290.r2520052018@nixpkgs.nixlore.dev>
In-Reply-To: <367290@nixpkgs.nixlore.dev>
References: <367290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367290#pullrequestreview-2520052018
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Don't love it either, but it seems preferable to broken hardware acceleration, as long as the pinned FFmpeg version is still supported (which does seem to be the case).

Reviewed-by: alois31 <alois31@users.noreply.github.com>
