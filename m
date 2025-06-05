From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] google-cloud-sdk: 2nd fix for pyopenssl
Date: Thu, 05 Jun 2025 16:07:05 +0000
Message-ID: <413872.c2945116266@nixpkgs.nixlore.dev>
In-Reply-To: <413872@nixpkgs.nixlore.dev>
References: <413872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413872#issuecomment-2945116266
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we have a policy for this situation so it might be worth opening an issue to discuss this. I think the best thing to do is to change the second commit message. Squashing the commits won't work here because then the "cherry-picked from" information would be lost.

we need a more pragmatic approach, my colleagues can not work because of an issue which is open for 4 months already and the backport is still missing.

http://github.com/NixOS/nixpkgs/pull/414271
