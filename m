From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable amd gpu support
Date: Sun, 24 Mar 2024 22:44:08 +0000
Message-ID: <298135.c2016972455@nixpkgs.nixlore.dev>
In-Reply-To: <298135@nixpkgs.nixlore.dev>
References: <298135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298135#issuecomment-2016972455
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed after further testing that my typo is what led to neither version working for me.  After it was corrected this specific PR failed to build due to patchelf trying to patch the wrapped binary.

I have closed  issue #297487 as well, as a result.
