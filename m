From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jaxlib-bin: update gpuSrcs keys to 12.4
Date: Fri, 30 Aug 2024 09:46:33 +0000
Message-ID: <338199.c2320684513@nixpkgs.nixlore.dev>
In-Reply-To: <338199@nixpkgs.nixlore.dev>
References: <338199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338199#issuecomment-2320684513
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd. We still don't know what the missing key was. FWIW we could replace they attrset look-up with a function that returns a `trace` or a `throw` when the key is missing. Wouldn't matter for ofborg as long as all expected branches have the corresponding keys as they should
