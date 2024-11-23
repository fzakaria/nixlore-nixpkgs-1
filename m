From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sat, 23 Nov 2024 13:08:48 +0000
Message-ID: <354936.c2495474636@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2495474636
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Branch-off has happened.

For clarity: I don't actually use jellyfin (yet), so all I did is to ensure the ffmpeg API works as upstream expects it to.

What this PR therefore needs in order to move forward is testing from people who use jellyfin and especially those who make use of hardware accel.  
If that describes you, please do give it a spin. It cleanly applies to both master/unstable aswell as 24.11 and can be tested on either.
