From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: fix darwin linking issues
Date: Fri, 03 May 2024 23:30:58 +0000
Message-ID: <308504.c2093883940@nixpkgs.nixlore.dev>
In-Reply-To: <308504@nixpkgs.nixlore.dev>
References: <308504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308504#issuecomment-2093883940
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got my hands on a Mac and tried it both.
Although I like the solution from @Fugoes for maintainability, it seems to increase the closure size. (it includes the -dev output)
I think keeping the closure size small is important, so I think I prefer this PR.
Edit: I'll check the contents of the PR later.
