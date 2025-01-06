From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: protonmail-bridge-gui
Date: Mon, 06 Jan 2025 13:43:35 +0000
Message-ID: <371174.c2573140108@nixpkgs.nixlore.dev>
In-Reply-To: <371174@nixpkgs.nixlore.dev>
References: <371174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371174#issuecomment-2573140108
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was due to `breakpad` failing to build, as reported in https://github.com/NixOS/nixpkgs/issues/368994 and fixed by https://github.com/NixOS/nixpkgs/pull/369787.

Please check which package is actually broken before reporting.
