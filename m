From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nix: 2.18 -> 2.24
Date: Tue, 20 Aug 2024 20:51:18 +0000
Message-ID: <335342.c2299742598@nixpkgs.nixlore.dev>
In-Reply-To: <335342@nixpkgs.nixlore.dev>
References: <335342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335342#issuecomment-2299742598
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have debugged the devenv issue above and it is caused by insufficient care in backporting protocol changes to the devenv nix fork, rather than any bug in CppNix. However, it does have user impact and devenv will have to roll a new version that is not broken to mitigate that user impact.
