From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `obs-studio`
Date: Mon, 11 Dec 2023 14:31:57 +0000
Message-ID: <273205.c1850197816@nixpkgs.nixlore.dev>
In-Reply-To: <273205@nixpkgs.nixlore.dev>
References: <273205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273205#issuecomment-1850197816
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `nixpkgs.config.pulseaudio = false;` is causing some massive rebuilds on your end and likely causing the breakage here.
That's also why it couldn't just fetch from the binary cache.

Try without this line.
