From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb build requires a lot more memory than before
Date: Thu, 04 Jul 2024 15:39:44 +0000
Message-ID: <305015.c2209253104@nixpkgs.nixlore.dev>
In-Reply-To: <305015@nixpkgs.nixlore.dev>
References: <305015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305015#issuecomment-2209253104
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce currently. 
It's back to where it was before I reported the bug.
mongo-db is still built from source every time, but it doesn't take that long and that much ram and disk space anymore.
