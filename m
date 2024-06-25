From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jaxlib: fix bazel hash
Date: Tue, 25 Jun 2024 20:51:43 +0000
Message-ID: <321559.c2189946231@nixpkgs.nixlore.dev>
In-Reply-To: <321559@nixpkgs.nixlore.dev>
References: <321559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321559#issuecomment-2189946231
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      Is it the reason why I struggle finding a way to update and fix the hash mismatch in a custom overlay ?

No, this is just what makes it less convenient to debug. I'm pretty sure the reason starts with the letter "B".

Gaetan just found a cached `...-deps.tar.gz` from the previous iteration, he can now compare it with the new one
