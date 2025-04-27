From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vrcx: Build from source
Date: Sun, 27 Apr 2025 22:07:01 +0000
Message-ID: <402174.r2797751265@nixpkgs.nixlore.dev>
In-Reply-To: <402174@nixpkgs.nixlore.dev>
References: <402174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402174#pullrequestreview-2797751265
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LGTM, we should probably add `--no-install` and `--ozone-platform-hint=auto` to launch args so vrcx doesnt need to relaunch and add that param itself but thats a minor thing.

I am unable to launch VRCX on my arm laptop due to some errors complaining about `SQLite.Interop.dll` not being loaded but the overlap between people using NixOS on arm platforms and playing VRChat is effectively zero but to be safe maybe just mark arm platforms as being broken.
