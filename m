From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 22 Jan 2026 22:14:52 +0000
Message-ID: <372931.c3787015263@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#issuecomment-3787015263
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed a minor cleanup to drop no longer used `toValidStoreName` as:
- https://github.com/NixOS/nixpkgs/pull/482823
