From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: fix building with clang
Date: Sun, 19 Jan 2025 09:57:12 +0000
Message-ID: <374236.c2600788146@nixpkgs.nixlore.dev>
In-Reply-To: <374236@nixpkgs.nixlore.dev>
References: <374236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374236#issuecomment-2600788146
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cjson.override { stdenv = clangStdenv; }` already builds for me without this PR (x64 Linux).

In any case, the conditional needs to be tweaked to exclude the Darwin clang configuration (which works already), or the PR must target staging.
