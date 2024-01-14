From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: make version part of the interface
Date: Sun, 14 Jan 2024 16:35:39 +0000
Message-ID: <280904.c1890999654@nixpkgs.nixlore.dev>
In-Reply-To: <280904@nixpkgs.nixlore.dev>
References: <280904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280904#issuecomment-1890999654
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd almost prefer for it not to be but, really, you should be overriding src anyways if you're overriding the version. The hash won't match anyways.

I guess we could also make hash and src an explicit part of the interface; making it fetch ffmpeg versions from the upstream repo.
