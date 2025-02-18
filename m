From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: ffmpeg_4 -> ffmpeg_6
Date: Tue, 18 Feb 2025 20:04:27 +0000
Message-ID: <383161.c2666821574@nixpkgs.nixlore.dev>
In-Reply-To: <383161@nixpkgs.nixlore.dev>
References: <383161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383161#issuecomment-2666821574
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used that same patch myself in my overlay and it fixed my VLC VAAPI issue. :+1: (I didn't try this exact PR though, just used the same upstream patch.)

Could this be then backported to 24.11?
