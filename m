From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] ffmpeg_4: almost drop
Date: Sat, 24 Aug 2024 23:06:32 +0000
Message-ID: <336401.c2308567541@nixpkgs.nixlore.dev>
In-Reply-To: <336401@nixpkgs.nixlore.dev>
References: <336401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336401#issuecomment-2308567541
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m planning to fold the FFmpeg 5 removal note into the one about FFmpeg 7 becoming the default, and add more warnings about FFmpeg 4 there when I do that PR, since otherwise I’d be writing something about FFmpeg versions just to rewrite it again a few days from now. (And, anyway, we’ll still have a couple binary packages pinning `ffmpeg_4`, and it’s not the end of the world if out‐of‐tree users do it, so long as they know it’s on borrowed time, so I think “if necessary” is about strong enough as it stands.)
