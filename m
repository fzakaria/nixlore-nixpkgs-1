From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cross-seed: create outputDir on start and re-enable test
Date: Sun, 23 Feb 2025 17:46:34 +0000
Message-ID: <384570.c2677005865@nixpkgs.nixlore.dev>
In-Reply-To: <384570@nixpkgs.nixlore.dev>
References: <384570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384570#issuecomment-2677005865
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevincox here's the fix!

As far as I could tell it's not really an issue with the sandboxing per-se, it's just a combination of a now-fixed bug in cross-seed and me forgetting to create the directory in the module. Both of those are now taken care of!
