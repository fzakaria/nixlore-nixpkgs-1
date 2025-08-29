From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Fri, 29 Aug 2025 21:43:29 +0000
Message-ID: <417048.c3238351634@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3238351634
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the only thing that's keeping me from merging this, is indeed the size of the vendored lock file.

Both of those options sound like they would improve the situation, but I don't know yarn enough to make the call on which approach would be better here.
