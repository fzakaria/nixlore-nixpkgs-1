From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some python programs are in python-modules
Date: Mon, 05 Aug 2024 10:44:12 +0000
Message-ID: <332191.c2268765857@nixpkgs.nixlore.dev>
In-Reply-To: <332191@nixpkgs.nixlore.dev>
References: <332191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332191#issuecomment-2268765857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think having a top-level alias is a necessity. If any of those are *only* tools and don't provide an API, they should be removed from `python3Packages`. But having `mainProgram` is not a sufficient condition.
