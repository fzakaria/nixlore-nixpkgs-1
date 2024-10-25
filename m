From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dmd
Date: Fri, 25 Oct 2024 06:20:54 +0000
Message-ID: <350898.c2436968495@nixpkgs.nixlore.dev>
In-Reply-To: <350898@nixpkgs.nixlore.dev>
References: <350898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350898#issuecomment-2436968495
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very weird I wonder what caused this, the package hasn't been updated in months and the offending test has been in dmd for forever. I'm not sure exactly what the issue is so I've opened #351090 to remove the test permanently (as @matt1432 suggested).
