From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3PackagesWithNumpy2: init
Date: Sun, 08 Sep 2024 22:12:04 +0000
Message-ID: <339657.c2336841492@nixpkgs.nixlore.dev>
In-Reply-To: <339657@nixpkgs.nixlore.dev>
References: <339657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339657#issuecomment-2336841492
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume removing `python311Packages` is not an option because ML stuff depends on it, in particular tensorflow? I think if we could remove it and add `python3PackagesWithNumpy2` instead this might not be the worst idea.
