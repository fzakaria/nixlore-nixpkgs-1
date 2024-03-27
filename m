From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: 0.20.1-unstable-2024-02-18 -> 0.20.1-unstable-2024-03-08
Date: Wed, 27 Mar 2024 08:55:54 +0000
Message-ID: <296371.c2022242714@nixpkgs.nixlore.dev>
In-Reply-To: <296371@nixpkgs.nixlore.dev>
References: <296371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296371#issuecomment-2022242714
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the test logs it seems like for some reason a derivation requires `x86_64-linux` despite testing `x86_64-darwin`. I don't think this is actually related to invidious at all? The tests don't specify anything linux-specific either as far as I can tell. I don't have a darwin machine available to test what exactly is going wrong here.

@GaetanLepage maybe try rebasing onto a current `nixpkgs-unstable` in case this issue has been fixed somewhere in nixpkgs?
