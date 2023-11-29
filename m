From: "llyyr" <llyyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Wed, 29 Nov 2023 11:06:19 +0000
Message-ID: <269415.c1831683237@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1831683237
X-GitHub-Login: llyyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could simply disable vf_libplacebo from ffmpeg for some time to fix build with ffmpeg 6.0(.1). Or patch it with this upstream commit (https://github.com/FFmpeg/FFmpeg/commit/1231003c3c6d4839a9e838d06f8e16ee7690958f). Here's a version of it [rebased to apply on 6.0 
](https://build.opensuse.org/package/view_file/multimedia:libs/ffmpeg-6/0001-avfilter-vf_libplacebo-remove-deprecated-field.diff?expand=1)
