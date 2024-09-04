From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unl0kr: 2.0.0 -> 3.2.0
Date: Wed, 04 Sep 2024 23:02:30 +0000
Message-ID: <319126.c2330294123@nixpkgs.nixlore.dev>
In-Reply-To: <319126@nixpkgs.nixlore.dev>
References: <319126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319126#issuecomment-2330294123
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll probably step up as the maintainer since I want to add the much needed configuration feature (for themes and hacks) and because I actively use unl0kr on at least two of my devices.

FYI, having the config there is not enough, especially since unl0kr can't read it at boot (seems like a huge oversight, but then again NixOS has ways to work around this, which I've used and tested. All that remains is to translate my imperative crud to something declarative and stateful)
