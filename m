From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-mitm: add missing `pynacl` dependency
Date: Sun, 03 Nov 2024 09:42:39 +0000
Message-ID: <353306.c2453345689@nixpkgs.nixlore.dev>
In-Reply-To: <353306@nixpkgs.nixlore.dev>
References: <353306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353306#issuecomment-2453345689
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has been fixed in staging recently. When building `ssh-mitm` on master I can't reproduce the original issue anymore.

See https://github.com/NixOS/nixpkgs/commit/50d865aa192645e10064173422b394a12aecdfea
