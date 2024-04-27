From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.undetected-chromedriver: init at 3.5.4
Date: Sat, 27 Apr 2024 18:25:56 +0000
Message-ID: <277808.c2081121867@nixpkgs.nixlore.dev>
In-Reply-To: <277808@nixpkgs.nixlore.dev>
References: <277808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277808#issuecomment-2081121867
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries @ToasterUwU !

I have not touched that other PR in a bit, I will see if I can get that merged sooner. It may not be necessary, as the binary I need might already be a part of the `electron` derivation. In the meantime yes, I think you could add an overlay as a workaround. Alternatively, if you just have a few projects that depend on `undetected-chromedriver`, maybe just clone [the branch of my fork](https://github.com/liam-murphy14/nixpkgs/tree/garbage-merge-again), and use it as your `nixpkgs` input for the flakes for those projects. It has been working pretty well for me !
