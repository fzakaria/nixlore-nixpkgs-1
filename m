From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vivaldi-ffmpeg-codecs on aarch64
Date: Wed, 24 Apr 2024 12:30:50 +0000
Message-ID: <304751.c2074837523@nixpkgs.nixlore.dev>
In-Reply-To: <304751@nixpkgs.nixlore.dev>
References: <304751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304751#issuecomment-2074837523
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble testing this. Whenever I install `vivaldi` (on x86_64) it seems to play most videos fine even though `proprietaryCodecs` are disabled by default. If I try to build with `proprietaryCodecs` enabled, it doesn't seem to enable any more videos to play. I need a website with a video that plays fine with `proprietaryCodecs` enabled but doesn't play without them.
