From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Regression test for libvirt NSS modules
Date: Mon, 01 Jul 2024 19:40:34 +0000
Message-ID: <323728.c2200889131@nixpkgs.nixlore.dev>
In-Reply-To: <323728@nixpkgs.nixlore.dev>
References: <323728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323728#issuecomment-2200889131
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jchv Confirmed. Through hurry, this PR was based on the old master branch (before we added the fix). I rebased it on the up-to-date master. If you try again, the test will pass. Sorry for the extra roundtrip. At least we now proved the regression :smile:
