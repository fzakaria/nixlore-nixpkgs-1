From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Collabora
Date: Wed, 01 May 2024 03:02:27 +0000
Message-ID: <308151.c2087905792@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151#issuecomment-2087905792
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I just need to build a `chroot` environment with `buildFHSEnv` but I didn't know about `buildFHSEnv` at the time. What I'm not sure about is that it may need to build a minimal environment from the cool executables, but I haven't gotten that far.

Also, I don't fully understand what I was doing, so part of it was just getting it to ocmpile.
I don't know if I missed any flags that I was supposed to add, but I followed the instructions as closely as possible.
