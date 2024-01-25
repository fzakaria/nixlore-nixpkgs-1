From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: Use `mix release` to build instead of escript
Date: Thu, 25 Jan 2024 12:09:10 +0000
Message-ID: <283447.c1910073122@nixpkgs.nixlore.dev>
In-Reply-To: <283447@nixpkgs.nixlore.dev>
References: <283447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283447#issuecomment-1910073122
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are you both satisfied with the module ?
> (personally I am, I just want to make sure we are good to go).

No, I still have some documentation fixes to make. Additionally, the original issue that was caused by using escript has actually been [fixed](https://github.com/livebook-dev/livebook/pull/2439), so the teams functionality works even without this PR, at least once there's a new release of Livebook. I am unsure if we'd rather stick to the old way of doing it (accepting that the teams feature does not work until there's a new release), or merge this PR and change how livebook is built.
