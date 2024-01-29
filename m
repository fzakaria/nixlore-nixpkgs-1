From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: Support fetching signed tags over dumb http transport
Date: Mon, 29 Jan 2024 23:13:34 +0000
Message-ID: <283663.c1915739509@nixpkgs.nixlore.dev>
In-Reply-To: <283663@nixpkgs.nixlore.dev>
References: <283663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283663#issuecomment-1915739509
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the problem was introduced in #104714.  FYI: @thomasjm @primeos 

I think this PR will fix #115145. FYI: @eduardosm 
I think this PR will fix #126848. FYI: @sternenseemann
