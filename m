From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.4.1 -> 2025.4.11
Date: Thu, 24 Apr 2025 17:06:11 +0000
Message-ID: <400397.c2828300622@nixpkgs.nixlore.dev>
In-Reply-To: <400397@nixpkgs.nixlore.dev>
References: <400397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400397#issuecomment-2828300622
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is your sandbox setting the same on x86 as aarch64?
> 
> I don't have aarch64, only x86_64. I see it works on aarch64 only through PR checks. Locally I'm able to reproduce this failure on x86_64, my sandbox is 'relaxed'.

To be honest, I would disable the test and move on.
