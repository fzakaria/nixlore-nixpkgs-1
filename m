From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 08 Mar 2024 07:53:02 +0000
Message-ID: <272380.c1985212204@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1985212204
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand that the fixed output derivation won't work if upstream didn't do its job properly, but I still don't like this trend of adding huge generated lock files to Nixpkgs. Anyway cie-middleware-linux looks good and appears to be reproducible.

I think it makes sense to store them somewhere nix related, but I think it should also be possible without somehow. Still better than abomination of having a new derivation for each dependency.
