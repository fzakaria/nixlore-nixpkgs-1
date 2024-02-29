From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix-workspace
Date: Thu, 29 Feb 2024 21:56:05 +0000
Message-ID: <292403.c1972036086@nixpkgs.nixlore.dev>
In-Reply-To: <292403@nixpkgs.nixlore.dev>
References: <292403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292403#issuecomment-1972036086
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I ran into the same, unfortunately opencv is a massive expression, and the diff for the recent change was also massive, so inlining and overriding are IMO out.

I ended up pulling ~~citrix~~ opencv from a working commit (b2d8e8b11cd6c88f49d4fb7f0d5dddbc8dd0aeb7).
