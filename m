From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Thu, 15 Aug 2024 21:37:40 +0000
Message-ID: <334924.c2292303088@nixpkgs.nixlore.dev>
In-Reply-To: <334924@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#issuecomment-2292303088
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth 

> where you'd otherwise need both ssh and nsenter.

This should also work fine on Darwin and BSDs whereas nsentr/cntr wouldn't.
