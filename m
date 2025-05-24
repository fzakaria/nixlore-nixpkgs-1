From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Sat, 24 May 2025 07:03:25 +0000
Message-ID: <410179.c2906525504@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2906525504
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still confused. I'm pretty sure what you _actually_ want is `bar.override { fooSupport = false; }` instead of `bar.override { foo = null; }`? But even disregarding that, this is an API break, and it got merged without due diligence during freeze, which should not have happened. We can discuss this properly now that 25.05 is released.
