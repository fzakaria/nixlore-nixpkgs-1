From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Mon, 08 Dec 2025 14:49:30 +0000
Message-ID: <398625.c3627291448@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-3627291448
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I wonder why this is only now affecting regular ffmpeg. We should probably submit this upstream first. At the time the jellyfin team had no interest in making such a patch on their fork, and I did not reproduce for regular ffmpeg.
