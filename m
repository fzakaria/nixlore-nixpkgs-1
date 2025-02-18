From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Tue, 18 Feb 2025 23:31:34 +0000
Message-ID: <383071.c2667157117@nixpkgs.nixlore.dev>
In-Reply-To: <383071@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#issuecomment-2667157117
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @GaetanLepage !

Thanks. I have added platform as `linux`.  Would that be the right term because I want to skip the build for `darwin`. It cannot be compiled natively for MacOS. [ref](https://www.orfeo-toolbox.org/CookBook-develop/First_Steps.html#macos)
