From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celestegame: init at 1.4.0.0{,+everest.5806}
Date: Thu, 15 May 2025 06:01:12 +0000
Message-ID: <371078.c2882649607@nixpkgs.nixlore.dev>
In-Reply-To: <371078@nixpkgs.nixlore.dev>
References: <371078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371078#issuecomment-2882649607
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. This definitely needs some thought. I am very busy this week (and probably next two weeks too), but I will try to find time to find a good way of solving the problem of launching Celeste from Olympus.

For the update script, I forgot that I also need to escape `&` in the new URL in `update-source-verion`... Will open a new PR for this.

Also thank you very much for working on the NixOS module.
