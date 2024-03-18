From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Mon, 18 Mar 2024 17:25:39 +0000
Message-ID: <285362.c2004520732@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-2004520732
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But the package could also use some refactoring and cleanup. Especially, I would recommended to set subPackages to only build what is necessary (I'll add that to the docs as soon as I find the time).
> 
> So I reduced it down to `pkg//cmd/grafana{,-{server,cli}}` and the tests are still passing which is an indicator to me that this is sufficient. OTOH this also means that no tests at all are executed. Any suggestions on how to still 'run the test-suite?

That's what https://github.com/NixOS/nixpkgs/pull/284568 does.
