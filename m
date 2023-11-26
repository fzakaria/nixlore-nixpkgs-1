From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Sun, 26 Nov 2023 11:45:13 +0000
Message-ID: <269415.c1826761286@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1826761286
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we wait for this ffmpeg issue to be resolved, we could update libplacebo only for mpv by creating a new package for the new version. This way the other packages would still build without problems and we could update mpv to 0.37.0.

I was thinking this too. I was going to first try ffmpeg 6.1, which might have a fix, but I'm not having success building it, will try it again later.
