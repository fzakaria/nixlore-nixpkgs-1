From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: add "wpa2" to authentication.mode enum
Date: Fri, 10 May 2024 21:56:16 +0000
Message-ID: <309028.c2105316985@nixpkgs.nixlore.dev>
In-Reply-To: <309028@nixpkgs.nixlore.dev>
References: <309028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309028#issuecomment-2105316985
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> Sure that'd be good. Just FYI I'm not against adding this I just wasn't sure whether it would be worth the confusion since the the same can be achieved by setting one other option. But I guess it isn't bad for discoverability at least.

Done. The enum value is now "wpa2-sha1", and the doc mentions that this is not recommended.

> There are some other occurrences of wpa2-sha256 in option docstrings which might need to be updated to say "wpa2-sha1" or "wpa2-sha256"

Good spot. Updated. :)
