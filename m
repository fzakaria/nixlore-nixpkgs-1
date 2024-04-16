From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: 3.4.2 -> 3.5.1
Date: Tue, 16 Apr 2024 08:52:57 +0000
Message-ID: <302361.c2058577768@nixpkgs.nixlore.dev>
In-Reply-To: <302361@nixpkgs.nixlore.dev>
References: <302361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302361#issuecomment-2058577768
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look at https://logs.ofborg.org/?key=nixos/nixpkgs.302361&attempt_id=6920200c-d388-46df-9605-2a84f3fae2ab and I believe this line needs to be patched

https://github.com/MeVisLab/pythonqt/blob/16da4f90e5af8d8c99b3e0c28d1cefc637ba4ad5/generator/main.cpp#L100

and prefix the Library with $out

maybe I'm wrong, just throwing it in here.
