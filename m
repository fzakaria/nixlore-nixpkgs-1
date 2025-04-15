From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-pam: remove BerkeleyDB dependency
Date: Tue, 15 Apr 2025 05:33:33 +0000
Message-ID: <397693.c2803857038@nixpkgs.nixlore.dev>
In-Reply-To: <397693@nixpkgs.nixlore.dev>
References: <397693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397693#issuecomment-2803857038
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure this should just be closed due to the license change. Nothing is stopping us from using GPL software in nixpkgs, and if there is a security gain it might be worth considering.

sure, but please keep in mind: the linkining applications need to get switched to GPL as well. E.g. openssh which links against linux-pam / libpam.so, need to get switched to GPL as well.

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20linux-pam&type=code

The other solution would be to remove userdb support from linux-pam and get rid of the reason for the db reference, but i dont know if this is feasible overall.
