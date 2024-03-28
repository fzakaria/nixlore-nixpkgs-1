From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] github-desktop 3.3.6 -> 3.3.12
Date: Thu, 28 Mar 2024 08:20:37 +0000
Message-ID: <298087.c2024648332@nixpkgs.nixlore.dev>
In-Reply-To: <298087@nixpkgs.nixlore.dev>
References: <298087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298087#issuecomment-2024648332
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you mind adding all the missing phase hooks within this PR ?
> 
> you mean testing scripts ?

No, the `runHook preUnpack`, `runHook postUnpack`, `runHook preInstall`, `runHook postInstall`.
