From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Mon, 20 Jan 2025 12:32:48 +0000
Message-ID: <366190.c2602309207@nixpkgs.nixlore.dev>
In-Reply-To: <366190@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#issuecomment-2602309207
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @snaakey Having a check requiring Users to set the package option when checkConfig is set to false sounds like an intersting idea. I'll look into it.

I thought about it again and i think for now we don't need such a check. It's added complexity and during debugging it is sometimes quite helpful to disable it shortly. But since i don't expect the "bird3" default to change anytime soon again it seems unncesary to enforce setting it now already.
But i think if there ever is another major change (bird4 or whatever) it's worth considering to introducing something along those lines then.
