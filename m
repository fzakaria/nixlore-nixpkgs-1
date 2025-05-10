From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gftp: workaround incompatible pointer types
Date: Sat, 10 May 2025 09:38:05 +0000
Message-ID: <405643.c2868693668@nixpkgs.nixlore.dev>
In-Reply-To: <405643@nixpkgs.nixlore.dev>
References: <405643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405643#issuecomment-2868693668
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msbence I think in general the implications of a small patch files are often easier to estimate then those of a compiler flag affecting the whole package.
But in this case I think both should be fine and was mostly curios. Thanks for the fix!
