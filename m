From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ukmm: 0.10.1 -> 0.11.0
Date: Tue, 23 Apr 2024 02:09:51 +0000
Message-ID: <305674.c2071279275@nixpkgs.nixlore.dev>
In-Reply-To: <305674@nixpkgs.nixlore.dev>
References: <305674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305674#issuecomment-2071279275
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working by switching it to use the egl renderer with libglvnd. It was previously falling back to the glx renderer, but ukmm is designed to try egl first.
