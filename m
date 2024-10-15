From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2024-10-12
Date: Tue, 15 Oct 2024 06:00:07 +0000
Message-ID: <348150.c2412962937@nixpkgs.nixlore.dev>
In-Reply-To: <348150@nixpkgs.nixlore.dev>
References: <348150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348150#issuecomment-2412962937
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mh, yeah idk as it was changing the overall override logic of Linux kernels with variants and might break user configs. That is the conflict causing pr https://github.com/NixOS/nixpkgs/pull/330834

What I am wondering, why do other kernel bumps not having problems here (or don't I see that? 😄 ) or aren't they backporting?
