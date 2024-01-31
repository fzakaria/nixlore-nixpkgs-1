From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: use current ffmpeg, update meta.homepage to https
Date: Wed, 31 Jan 2024 21:47:16 +0000
Message-ID: <281043.c1920029446@nixpkgs.nixlore.dev>
In-Reply-To: <281043@nixpkgs.nixlore.dev>
References: <281043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281043#issuecomment-1920029446
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be reverted, see #283083. Changing `ffmpeg` back to `ffmpeg_4` solves the issue.
