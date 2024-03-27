From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No video output on VLC for AV1 encoded videos
Date: Wed, 27 Mar 2024 13:38:31 +0000
Message-ID: <299174.c2022795831@nixpkgs.nixlore.dev>
In-Reply-To: <299174@nixpkgs.nixlore.dev>
References: <299174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299174#issuecomment-2022795831
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just so im clear, the issue does not happen on macOS with VLC not from nixpkgs. Only on NixOS does the problem happen. Did you reproduce it on NixOS?

- My machine is an AMD processor with an AMD video board. I do not have an Apple. Also I use nothing besides NixOS.
- I downloaded the file you linked above
- I tested it with mpv. Worked fine
- I tested it with vlc. Black screen plus sound
- I tested it by setting `VDPAU_TRACE=1`, and it worked like mpv
