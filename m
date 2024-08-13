From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: cannot find vscode installation
Date: Tue, 13 Aug 2024 07:23:14 +0000
Message-ID: <334253.c2285531415@nixpkgs.nixlore.dev>
In-Reply-To: <334253@nixpkgs.nixlore.dev>
References: <334253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334253#issuecomment-2285531415
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you try `nix-shell -p vscode github-desktop`? (if gui works under nix-shell :D)
