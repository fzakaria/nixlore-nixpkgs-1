From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flowtime: fix build
Date: Thu, 21 Dec 2023 23:14:38 +0000
Message-ID: <275906.c1867040946@nixpkgs.nixlore.dev>
In-Reply-To: <275906@nixpkgs.nixlore.dev>
References: <275906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275906#issuecomment-1867040946
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dig through the original issue further, it looks like it will only breaks on machine without gstreamer. In fact, both #272124 and #275906 _works_ on my machine, tested using `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'` or `nix-build . -A flowtime`. Not sure why this happens. However I will test this pr soon :)

That must be why I haven't gotten this when I made the old PR. Thanks for the clarification!
