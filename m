From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitversion: build is defective
Date: Sat, 08 Nov 2025 19:32:01 +0000
Message-ID: <425327.c3506823259@nixpkgs.nixlore.dev>
In-Reply-To: <425327@nixpkgs.nixlore.dev>
References: <425327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425327#issuecomment-3506823259
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always fetchTree [an old commit ](https://www.nixhub.io/packages/gitversion) or make a flake/NUR package. Unless you also want to package dependent tools for nixpkgs.

Nixpkgs seems a little starved for resources and [old versions do get dropped if they're unfixable](https://github.com/NixOS/nixpkgs/issues/418681). What this package really needs is someone who can dig down into the interaction between the code and the builder. My guess is that the code somehow breaks if the executable is in the wrong place or has wrong permissions - not that the build itself is broken.
