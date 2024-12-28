From: "jpteb" <jpteb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: patch incorrect calloc argument order
Date: Sat, 28 Dec 2024 14:19:34 +0000
Message-ID: <368703.c2564336145@nixpkgs.nixlore.dev>
In-Reply-To: <368703@nixpkgs.nixlore.dev>
References: <368703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368703#issuecomment-2564336145
X-GitHub-Login: jpteb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! One nitpick: can you "fetchpatch" the patch instead?

I'm not sure what you had in mind to be honest. I could also use their commits, but I was worried that might break something since I don’t know what has changed between `v1.8.0` and now. Let me know if that works for you, or if I should use their commits instead. In that case, we could temporarily switch to their `testing` branch and revert to the tag once a new release is available.
