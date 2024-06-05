From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: use upstream's default cryptographic algorithms
Date: Wed, 05 Jun 2024 12:29:43 +0000
Message-ID: <316934.c2149714320@nixpkgs.nixlore.dev>
In-Reply-To: <316934@nixpkgs.nixlore.dev>
References: <316934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316934#issuecomment-2149714320
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should document in the options that null means upstreams defaults. Also we should add a release note entry.

Done.

> Did you do a comparison which algorithms are now enabled again?

I see you've commented with the new selections, thanks for that!

> Is there maybe some upstream guidance we could use instead like those algorithms are soon to be disabled by default and if you can, you should already disable them?

https://www.openssh.com/releasenotes.html includes "Future deprecation notices". The only current such notice is the future removal of DSA support, which we recently expedited: https://github.com/NixOS/nixpkgs/pull/300716 :+1:
