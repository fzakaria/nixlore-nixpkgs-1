From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeShellWrapper cannot be used with buildEnv when cross-compiling
Date: Sun, 21 Apr 2024 22:54:46 +0000
Message-ID: <305668.c2068239710@nixpkgs.nixlore.dev>
In-Reply-To: <305668@nixpkgs.nixlore.dev>
References: <305668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305668#issuecomment-2068239710
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Perhaps the `makeWrapper` error message should be updated to be more helpful in this situation? I don't think it would cause any mass rebuilding, as it's an evaluation thing.
