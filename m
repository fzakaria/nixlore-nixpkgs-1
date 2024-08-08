From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.1 -> 18.2.4
Date: Thu, 08 Aug 2024 03:11:34 +0000
Message-ID: <330226.c2274869949@nixpkgs.nixlore.dev>
In-Reply-To: <330226@nixpkgs.nixlore.dev>
References: <330226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330226#issuecomment-2274869949
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could either wait for it to get merged, or pin setuptools to the latest pre-70.0.0 version (69.5.1).

We just include that patch.

I pushed a fix for that. It removes the above `ImportError`.
