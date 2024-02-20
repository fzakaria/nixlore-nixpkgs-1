From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stremio: add ffmpeg as runtime dependency to PATH
Date: Tue, 20 Feb 2024 02:38:03 +0000
Message-ID: <290070.c1953393553@nixpkgs.nixlore.dev>
In-Reply-To: <290070@nixpkgs.nixlore.dev>
References: <290070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290070#issuecomment-1953393553
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added the `backport release-23.11` as this fixes a derivation bug, as described above, and so I believe it should be backported when merged.
