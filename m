From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: not an ELF binary
Date: Thu, 10 Apr 2025 11:18:30 +0000
Message-ID: <397271.c2792409620@nixpkgs.nixlore.dev>
In-Reply-To: <397271@nixpkgs.nixlore.dev>
References: <397271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397271#issuecomment-2792409620
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. What exact commit and branch of nixpkgs are you on (note that `nixpkgs-*` and `nixos-*` are different kind of branches)?
2. Check the last line of the `wine` wrapper, does it start with `exec -a "$0"`? I added that flag in #396603 to fix staging versions of Wine, and I hope it won't break anything else.
