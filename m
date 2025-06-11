From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web-unwrapped,desktop}: 1.11.102 -> 1.11.103
Date: Wed, 11 Jun 2025 16:01:41 +0000
Message-ID: <415625.c2963381668@nixpkgs.nixlore.dev>
In-Reply-To: <415625@nixpkgs.nixlore.dev>
References: <415625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415625#issuecomment-2963381668
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea if this was ever working with the darwin sandbox enabled

I built it myself on Nix community Darwin builder (not sure if it has sandbox disabled though). It was certainly building fine. 

Even the previous version was fine as I verified it as well (https://github.com/NixOS/nixpkgs/pull/410555#issuecomment-2955486128).

Given Darwin support was only merged recently and this is a security fix, I am willing to merge this and let it break. 

Since you are the one who added Darwin to meta platforms @mio-19, could you take a look if you can fix it?
