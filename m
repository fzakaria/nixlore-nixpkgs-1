From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quirc: Use dylib with absolute install name on Darwin
Date: Fri, 19 Jul 2024 14:13:07 +0000
Message-ID: <328420.c2239276681@nixpkgs.nixlore.dev>
In-Reply-To: <328420@nixpkgs.nixlore.dev>
References: <328420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328420#issuecomment-2239276681
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm changing this to draft. After talking to @emilazy, I think it's better to fetchpatch the patches, or bump to unstable and update the vendored patch, that way that doesn't have to be done next version bump and I can fix whatever causes `patch unexpectedly ends in middle of line`.
