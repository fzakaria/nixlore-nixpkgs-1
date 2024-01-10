From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: fix database config when no passwordfile is defined
Date: Wed, 10 Jan 2024 13:35:40 +0000
Message-ID: <280009.c1884863926@nixpkgs.nixlore.dev>
In-Reply-To: <280009@nixpkgs.nixlore.dev>
References: <280009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280009#issuecomment-1884863926
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for quickly spotting the mistake :heart:
I should have noticed that in the first place :see_no_evil:

Ideally, this should be covered by the NixOS test in the future but the test is taking so long to succeed already. :/
