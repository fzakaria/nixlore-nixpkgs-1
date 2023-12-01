From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Fri, 01 Dec 2023 09:02:02 +0000
Message-ID: <270429.c1835721499@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#issuecomment-1835721499
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned, this was done on a much older revision of your PR.

I don't expect you to fix all the breakages I mentioned, just find their cause. It'll probably turn out to be unrelated for all of them but better double check. There's usually always one or two packages that actually break due to an ffmpeg bump and those will need an older version.
