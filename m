From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Tue, 19 Aug 2025 09:27:59 +0000
Message-ID: <423933.c3199969045@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3199969045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with that fix this merge broke a channel-blocking build.  It's unclear why, and it happens on aarch64 but not x86_64  🤕   (I was now bisecting with that fix on top)
https://hydra.nixos.org/build/305193018
