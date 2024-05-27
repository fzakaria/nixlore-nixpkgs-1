From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: fix build failure on darwin
Date: Mon, 27 May 2024 17:11:58 +0000
Message-ID: <315141.c2133847411@nixpkgs.nixlore.dev>
In-Reply-To: <315141@nixpkgs.nixlore.dev>
References: <315141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315141#issuecomment-2133847411
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sandydoo since this is touching Haskell modules (which is indeed the right way to do it!) I think we might need to first merge it to haskell-updates branch.

@sternenseemann or would it be OK with you if we merge this patch directly to main?
