From: "rcmlz" <rcmlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 12:38:05 +0000
Message-ID: <316431.c2191589044@nixpkgs.nixlore.dev>
In-Reply-To: <316431@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#issuecomment-2191589044
X-GitHub-Login: rcmlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be possible to hack together something where we symlink the tarball's files instead of copying them into the main package. This way they should not get cleared. What do you think, is it worth trying?

I am not able to hack together such a thing. Would the generic solutions to this situation not be - as suggested by you - to cache unfreeRedistributable packages? This was the [Issue](https://github.com/NixOS/nixpkgs/issues/83884) you linked.

I personally plan to use only the stable branch (School - things must work in class, no experiments on infrastructure during terms)

Alternatively I ask upstream if I can declare the package with a free license such that caching happens automatically?
