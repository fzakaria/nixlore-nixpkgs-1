From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-image: 0.21.0 -> 0.22.0
Date: Wed, 10 Jan 2024 19:29:48 +0000
Message-ID: <279415.c1885573676@nixpkgs.nixlore.dev>
In-Reply-To: <279415@nixpkgs.nixlore.dev>
References: <279415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279415#issuecomment-1885573676
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we don't seem to be the only ones with this issue:

https://github.com/scikit-image/scikit-image/issues/7061
https://github.com/scikit-image/scikit-image/issues/7104

In fact I note we omit that file for darwin aarch64, linking to this issue. I'd just expand that to darwin on all platforms.
