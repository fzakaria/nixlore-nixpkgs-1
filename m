From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Tue, 16 Jul 2024 12:00:27 +0000
Message-ID: <326249.c2230713723@nixpkgs.nixlore.dev>
In-Reply-To: <326249@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2230713723
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still confused why we're pinning an old version, when AIUI it used to work with the newer version, until a refactor broke the newer version.  Why not just undo that refactor?  Or do I misunderstand?
