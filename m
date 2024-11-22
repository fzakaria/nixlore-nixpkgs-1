From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide 0.13.3 on aarch64-darwin
Date: Fri, 22 Nov 2024 14:03:08 +0000
Message-ID: <354889.c2493840367@nixpkgs.nixlore.dev>
In-Reply-To: <354889@nixpkgs.nixlore.dev>
References: <354889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354889#issuecomment-2493840367
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed by #354914 and can probably be closed? At least for me, `neovide` from `nixpkgs-unstable` builds again on all my platforms (`x86_64-darwin`, `aarch64-darwin`, `x86_64-linux`).
