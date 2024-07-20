From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Sat, 20 Jul 2024 00:48:43 +0000
Message-ID: <286658.c2240805224@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-2240805224
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help, @chayleaf ! 

The package is building and is usable now, so I believe this PR is ready.

@lilyball  There is still one final issue left, the native build. Last time I looked into it, it depended on a specific GraalVM version that was removed from nixpkgs because it was EOL. So I expected it to be an issue when the base java build was finally fixed. I will start looking into it again, but in a different branch and mark this one as ready for review, because of the already great delay.
