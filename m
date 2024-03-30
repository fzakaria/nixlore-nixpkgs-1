From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xz: 5.4.6 -> 5.6.1"
Date: Sat, 30 Mar 2024 00:38:05 +0000
Message-ID: <300028.c2027846731@nixpkgs.nixlore.dev>
In-Reply-To: <300028@nixpkgs.nixlore.dev>
References: <300028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027846731
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it was in nixpkgs? https://github.com/NixOS/nixpkgs/pull/300028#issuecomment-2027772222. Also, as of right now we only know that it will trip when `argv[0] == /usr/sbin/sshd`, not _only_ when it's that, so there might be more cases. And maybe I'm mistaken, but couldn't this affect edge cases where it's being ran in an FHSenv? 

I do agree with the sentiment of having protocols in place for the future. As for the heads up, from what I can tell it was one person who discovered it and released it publically so the malicious actor couldn't do more to hide it, so I think it may have just been that they weren't aware of NixOS. Of course, I'd like a response from someone on the public team themselves.
