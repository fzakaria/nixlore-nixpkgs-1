From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyside2: use python.pkgs.distutils
Date: Fri, 20 Sep 2024 02:58:53 +0000
Message-ID: <342948.c2362662655@nixpkgs.nixlore.dev>
In-Reply-To: <342948@nixpkgs.nixlore.dev>
References: <342948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342948#issuecomment-2362662655
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~What have you done to test this? It seems like an improvement, but I think I tried essentially the same and it did not work. I believe it was because setuptools does not actually create the fake distutils module until it has itself been imported, so I needed to figure out a way to first import setuptools for each file. But maybe my understanding was confused...~~

~~But if this is now working without the absurd replacing, that would be great.~~

~~I will test this with with my app on Monday.~~

Ah, I see this is using your new distutils package. That's neat, and I expect this should work. I will still test in my particular use case on Monday and follow up here.
