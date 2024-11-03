From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add librist
Date: Sun, 03 Nov 2024 23:32:41 +0000
Message-ID: <353473.c2453619614@nixpkgs.nixlore.dev>
In-Reply-To: <353473@nixpkgs.nixlore.dev>
References: <353473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353473#issuecomment-2453619614
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick feedback!

Commit message updated

RIST is primarily used for packet loss recovery for multicast RTP streams

https://en.wikipedia.org/wiki/Reliable_Internet_Stream_Transport

RIST video
https://youtu.be/_vS7tpO_R1w?si=GgsoS2XS3O04tmwD

RIST verse SRT video
https://youtu.be/EDNlxN1VaBM?si=TFrcN4j-koyMgStl

Honestly, I haven't been able to compile ffmpeg with rist before (after a lot of trying), so I'm excited to be able to try it out
