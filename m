From: "LucasFA" <LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Tue, 07 Jan 2025 11:35:48 +0000
Message-ID: <316216.c2575066971@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2575066971
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case it was enough to `rm ~/.cache/spotify/{SingletonCookie,SingletonLock,SingletonSocket}`, no reboot nor logging out needed. I did not try to reduce further. Potentially related issue: #295670. This [comment](https://github.com/NixOS/nixpkgs/issues/295670#issuecomment-2185165153) offers deleting just `SingletonCookie`. 

It seems these are actually two issues - one regarding the SingletonCookie and another as of yet undiagnosed one.
