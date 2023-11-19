From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop-pnpm-deps
Date: Sun, 19 Nov 2023 14:58:39 +0000
Message-ID: <268517.c1817879532@nixpkgs.nixlore.dev>
In-Reply-To: <268517@nixpkgs.nixlore.dev>
References: <268517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268517#issuecomment-1817879532
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm. Git bisect shows that https://github.com/NixOS/nixpkgs/pull/265659 caused this on master. Yet if you build that PR's branch it works fine. So something broke between when that PR was opened and when it got merged

Edit: also fails in Hydra: https://hydra.nixos.org/build/241444244/nixlog/6
