From: "andersrh" <andersrh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] github-desktop 3.3.6 -> 3.3.12
Date: Mon, 01 Apr 2024 09:54:01 +0000
Message-ID: <298087.c2029505215@nixpkgs.nixlore.dev>
In-Reply-To: <298087@nixpkgs.nixlore.dev>
References: <298087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298087#issuecomment-2029505215
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Do you mind adding all the missing phase hooks within this PR ?
> > 
> > 
> > you mean testing scripts ?
> 
> No, the `runHook preUnpack`, `runHook postUnpack`, `runHook preInstall`, `runHook postInstall`.

unfortunately I'm not skilled enough with Nix yet to make those changes.
