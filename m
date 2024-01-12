From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Fri, 12 Jan 2024 20:59:51 +0000
Message-ID: <269415.c1889942501@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1889942501
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build ffmpeg ffmpeg.passthru.tests ffmpeg-full
@ofborg build ffmpeg_5 ffmpeg_5.passthru.tests ffmpeg_5-full
@ofborg build libplacebo libplacebo.passthru.tests
@ofborg build libplacebo_5 libplacebo_5.passthru.tests
@ofborg build vlc vlc.passthru.tests
