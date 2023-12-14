From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aacgain: autoreconf: error: 'configure.ac' is required
Date: Thu, 14 Dec 2023 14:05:21 +0000
Message-ID: <273907.c1855914519@nixpkgs.nixlore.dev>
In-Reply-To: <273907@nixpkgs.nixlore.dev>
References: <273907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273907#issuecomment-1855914519
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there even any more reason for beets to depend on aacgain (nor mp3gain for that matter) since AFAIK the default replaygain backend was changed to ffmpeg? @aszlig @doronbehar @lovesegfault @pjones
