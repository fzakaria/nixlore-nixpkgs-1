From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbd: init at 0-unstable-2024-02-17
Date: Sat, 17 Feb 2024 15:56:02 +0000
Message-ID: <289525.c1950242205@nixpkgs.nixlore.dev>
In-Reply-To: <289525@nixpkgs.nixlore.dev>
References: <289525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289525#issuecomment-1950242205
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Commands that the scripts uses like nc/awk/diff are not in your runtime dependencies but are used by your scripts, this indeed fails to execute.
> > > Please, check that all the dependencies are included.
> > 
> > 
> > I think the best approach should be to use resholve...
> 
> From the best of my understanding you should add them to the PATH on the makeWrapper.

Fixed. Can you give a look now?
