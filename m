From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pycairo: backport test fix
Date: Thu, 23 Nov 2023 13:01:54 +0000
Message-ID: <269158.c1824403467@nixpkgs.nixlore.dev>
In-Reply-To: <269158@nixpkgs.nixlore.dev>
References: <269158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269158#issuecomment-1824403467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as someone is willing to put effort into maintaining it, like this pr, i think it's worth keeping.

It is still requires putting more maintenance into shared python things which then often get forked and keep a separate version just for python2. This often happens afterwards because none of the people caring for the python infrastructure really care for python2.
