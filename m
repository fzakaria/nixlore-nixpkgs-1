From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Sun, 09 Feb 2025 10:04:28 +0000
Message-ID: <379881.c2646157373@nixpkgs.nixlore.dev>
In-Reply-To: <379881@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2646157373
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! I got `python312Packages.primp` to build on `x86_64-linux`.

If you apply https://github.com/shivaraj-bh/nixpkgs/commit/9732d363288582fb02bee2642a2a85df4d43d0a6 on top of the changes in this PR, it should work. 

That said, this is just a hack—it couples the `boringssl` patch with `primp`, which I’m not a fan of. I’d love to hear from others if there’s a better way to do this.
