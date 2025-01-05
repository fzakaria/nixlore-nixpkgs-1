From: "felixdorn" <felixdorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: protonmail-bridge-gui
Date: Sun, 05 Jan 2025 16:58:36 +0000
Message-ID: <371174.c2571688672@nixpkgs.nixlore.dev>
In-Reply-To: <371174@nixpkgs.nixlore.dev>
References: <371174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371174#issuecomment-2571688672
X-GitHub-Login: felixdorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a matter of patching `src/common/module.cc` to import \<algorithm>. I'll submit a PR tomorrow if it isn't fixed before.
