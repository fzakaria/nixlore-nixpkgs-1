From: "SzczurekYT" <SzczurekYT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Tue, 17 Nov 2026 21:17:08 +0000
Message-ID: <299174.c6961260571@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-6961260571
X-GitHub-Login: SzczurekYT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on nixpkgs-26.05, this [commit](https://github.com/nixOS/nixpkgs/commit/ac588ef1c914865dad517b337ea0eb9694a4021c)
I can play the file from the link, but I have other files that I recorded with OBS recently, that **I cannot** play. Remuxing them to mkv or using `--demux=avformat` helps (haven't tried messing with dav1d).
