From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 21:48:10 +0000
Message-ID: <345171.c2380992605@nixpkgs.nixlore.dev>
In-Reply-To: <345171@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#issuecomment-2380992605
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it has failed again? Didn't noticed that, I thought everything is ok. Ah, that's 4.17-slim that's failing, due to newer python being used.

I'll just switch it to python311 for 4.17-slim build.
