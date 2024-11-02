From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: disable xev{e,d} when under 7.1
Date: Sat, 02 Nov 2024 21:51:28 +0000
Message-ID: <353198.c2453171830@nixpkgs.nixlore.dev>
In-Reply-To: <353198@nixpkgs.nixlore.dev>
References: <353198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353198#issuecomment-2453171830
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VAAPI encode works but IDK about Nvidia. Jellyfin requires more features such as OpenCL for full hardware transcoding though. I've been meaning to figure that out and make our default ffmpeg have those features by default so that everyone can just use that.
