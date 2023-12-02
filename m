From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Sat, 02 Dec 2023 23:01:14 +0000
Message-ID: <270429.c1837274787@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#issuecomment-1837274787
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That one only claims to support ffmpeg_4 anyways. It was probably already broken by yours truly. Could you make it use ffmpeg_4?

This might sound strange but I fixed wl-screenrec build using ffmpeg_5 instead of ffmpeg or ffmpeg_4, going to see if other packages have the same behavior.
