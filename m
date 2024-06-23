From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Sun, 23 Jun 2024 02:29:38 +0000
Message-ID: <305015.c2184371087@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2184371087
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this also and saw that it seemed to be keeping the large linked object in the build directory which I believe is new behaviour.
