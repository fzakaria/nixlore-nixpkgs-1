From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Tue, 10 Dec 2024 22:53:16 +0000
Message-ID: <355116.c2533136310@nixpkgs.nixlore.dev>
In-Reply-To: <355116@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#issuecomment-2533136310
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, it will be a pretty monumental task to build from source since there are a very large amount of remote git repos that they pull in while building that, at least when I checked a few months ago, weren't easily able to be disabled.

The best way to do it would probably be to just upstream improvements to their build system from what I can tell. 

Edit:
See https://github.com/Slicer/Slicer/issues/7186
