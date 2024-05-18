From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Sat, 18 May 2024 13:14:33 +0000
Message-ID: <312546.c2118822708@nixpkgs.nixlore.dev>
In-Reply-To: <312546@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#issuecomment-2118822708
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now pushed a change which spawns the redis server on a custom port. Not sure why the darwin builds conflict with an already existing redis instance, let's see how it behaves now.
