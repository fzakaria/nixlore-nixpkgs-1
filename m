From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add basic x32 support
Date: Wed, 16 Apr 2025 12:46:56 +0000
Message-ID: <398802.c2809480681@nixpkgs.nixlore.dev>
In-Reply-To: <398802@nixpkgs.nixlore.dev>
References: <398802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398802#issuecomment-2809480681
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found some libraries that install to `libx32` as well, so not just gcc. Maybe we should add a `move-libx32.sh` hook to stdenv. I wish I could review as "request changes" on my own PR but that's not a thing.
