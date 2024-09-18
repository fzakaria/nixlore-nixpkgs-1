From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm: Remove withPlugins
Date: Wed, 18 Sep 2024 23:59:16 +0000
Message-ID: <340510.c2359645551@nixpkgs.nixlore.dev>
In-Reply-To: <340510@nixpkgs.nixlore.dev>
References: <340510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340510#issuecomment-2359645551
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to reintroduce some `withPlugins` thing on the top-level package only (implemented using `withPackages`). It's just problematic to have such constructs inside `pythonPackages`.
