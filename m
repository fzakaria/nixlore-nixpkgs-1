From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Wed, 15 Jan 2025 21:03:28 +0000
Message-ID: <359496.c2593931437@nixpkgs.nixlore.dev>
In-Reply-To: <359496@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#issuecomment-2593931437
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to pull in another reviewer who is familiar with fonts. 

I think you should check out the release from github and build it with `fontforge`. That's how the release zip files are generated.  See `pkgs/by-name/ne/newcomputermodern` for an example. 

(I also think this is why the build wasn't installing the right fonts in the first place.)
