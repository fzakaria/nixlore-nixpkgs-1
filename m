From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: allow the use of a token file
Date: Wed, 09 Apr 2025 15:47:02 +0000
Message-ID: <392769.c2790171310@nixpkgs.nixlore.dev>
In-Reply-To: <392769@nixpkgs.nixlore.dev>
References: <392769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392769#issuecomment-2790171310
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks a lot for your contribution!

Just a thought: I'm a little undecided if that functionality belongs to nixpkgs. Wouldn't it be simpler for you to just set the `token` input to the result of `lib.readFile` in your flake?

Might be that I'm missing the point here and that this could simplify mi life. I'm usually downloading the files from the factorio website and injecting them into the store.
