From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Mon, 01 Jul 2024 19:52:22 +0000
Message-ID: <323866.c2200912546@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#issuecomment-2200912546
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be clear, substituteInPlace does not allow for regexes. Would you be okay with unrolling (as|gcc|g++) to 3 similar copies of --replace-fail?

Oh, right. I only suggested it because I think it's common in nixpkgs. But actually, I think it might be more obvious this way, so let's keep it like this if you're fine with it

I'll approve once I get a chance to test it, should be pretty soon
