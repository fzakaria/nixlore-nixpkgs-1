From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 3.5 -> 3.6
Date: Sun, 11 Aug 2024 05:06:17 +0000
Message-ID: <320216.c2282544995@nixpkgs.nixlore.dev>
In-Reply-To: <320216@nixpkgs.nixlore.dev>
References: <320216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320216#issuecomment-2282544995
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Also (native) x86_64-darwin build fails now, though I don't have real evidence that the update is the cause:
https://hydra.nixos.org/build/268803889
-review says that it blocks ~3k builds.
