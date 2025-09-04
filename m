From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.46.5 -> 0.49.2
Date: Thu, 04 Sep 2025 22:23:18 +0000
Message-ID: <411491.c3256017478@nixpkgs.nixlore.dev>
In-Reply-To: <411491@nixpkgs.nixlore.dev>
References: <411491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411491#issuecomment-3256017478
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it looks like it was failing before this PR: https://github.com/NixOS/nixpkgs/issues/393125#issuecomment-2762411227.

So for now, I think it should just be marked as broken on darwin so we can get this update through.
