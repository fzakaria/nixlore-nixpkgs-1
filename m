From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate.libmateweather: build against libsoup_3
Date: Thu, 17 Apr 2025 07:36:45 +0000
Message-ID: <398828.c2812057497@nixpkgs.nixlore.dev>
In-Reply-To: <398828@nixpkgs.nixlore.dev>
References: <398828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398828#issuecomment-2812057497
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://src.fedoraproject.org/rpms/libmateweather/blob/rawhide/f/libmateweather.spec
Fedora runs libsoup_3 mostly, yet their libmateweather runs on libsoup_2 and it *seems* to work fine - we might not actually have to bump this here. I need to do some more testing...
