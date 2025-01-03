From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: clean up and refactor
Date: Fri, 03 Jan 2025 23:09:19 +0000
Message-ID: <357034.r2529815803@nixpkgs.nixlore.dev>
In-Reply-To: <357034@nixpkgs.nixlore.dev>
References: <357034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357034#pullrequestreview-2529815803
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Visual editor is finally working. I used to have problems with the built-in debugger (it didn't show up in the environment browser), which is also fixed in this PR. LGTM!

PS: compilation needs more RAM than previously. Restricting the number of cores helps.

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
