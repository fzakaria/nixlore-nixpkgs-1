From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make the autobpm plugin depend on librosa
Date: Sat, 07 Sep 2024 21:38:48 +0000
Message-ID: <340185.c2336459208@nixpkgs.nixlore.dev>
In-Reply-To: <340185@nixpkgs.nixlore.dev>
References: <340185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340185#issuecomment-2336459208
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patch, could you please make an effort to check if `beet autobpm <mp3-file>` works - librosa's docs state that this requires either `ffmpeg` available or GStreamer.
