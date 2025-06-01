From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: add OpenGL, OpusFile and LZO as dependencies
Date: Sun, 01 Jun 2025 22:47:19 +0000
Message-ID: <412757.c2928048313@nixpkgs.nixlore.dev>
In-Reply-To: <412757@nixpkgs.nixlore.dev>
References: <412757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412757#issuecomment-2928048313
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the risk of introducing scope creep into this PR (I can also make a PR if you want): while I was testing this PR I looked for `lzo` related stuff and I noticed `configureFlags = [ "--without-liblzo2" ];`, which seems to be cruft from before OpenTTD used CMake? I then also saw `prefixKey = "--prefix-dir=";` which is also only relevant for `./configure`? 🚂

EDIT: Found some other stuff I wanted to clean up, so made a PR after all.
