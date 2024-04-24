From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Wed, 24 Apr 2024 14:07:50 +0000
Message-ID: <297775.c2075040886@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2075040886
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but with git-annex it is easy to work around by simply disabling the offending test case(s). Here it seems that the ghc itself is calling it?
