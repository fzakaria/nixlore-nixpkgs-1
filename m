From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM upgrade (?) broke empty password logins
Date: Sun, 24 Mar 2024 22:29:59 +0000
Message-ID: <297920.c2016968581@nixpkgs.nixlore.dev>
In-Reply-To: <297920@nixpkgs.nixlore.dev>
References: <297920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297920#issuecomment-2016968581
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, my bisect also arrived at https://github.com/NixOS/nixpkgs/pull/282136/commits/bc73401bf642f80465900c38090dae5618cd5be1 `pam: 1.5.3 -> 1.6.0`. I'll bisect `pam` itself to get the idea when the regression was introduced and will update the upstream bug.
