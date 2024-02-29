From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `haskellPackages.time` is null?
Date: Thu, 29 Feb 2024 21:27:39 +0000
Message-ID: <292416.c1971991440@nixpkgs.nixlore.dev>
In-Reply-To: <292416@nixpkgs.nixlore.dev>
References: <292416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292416#issuecomment-1971991440
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to trace in case someone tries to derive them? I e not set them to null but to a dummy derivation that when force says something. I wasn’t aware time was bundled with GHC that’s why I didn’t even suspect it could be that.
