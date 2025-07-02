From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Wed, 02 Jul 2025 12:13:51 +0000
Message-ID: <327982.c3027647354@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-3027647354
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about adding it to nixpkgs unstable ?

I think you misunderstand what the stable / unstable division means. Stable versions don't have any breaking package updates (except for a few packages where keeping them outdated leaves them more broken like Discord or with security gaps... like Firefox) and that the modules will be (other than bug fixes) exactly the same. Unstable is kind of where all the development work happens, and during the branch off, __the next stable version is pulled from unstable__. There is no such thing as an unstable-only package, nor would such a thing make sense.
