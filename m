From: "thundertheidiot" <thundertheidiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envision: add tests and missing dependencies
Date: Sat, 28 Dec 2024 23:14:35 +0000
Message-ID: <367711.c2564553855@nixpkgs.nixlore.dev>
In-Reply-To: <367711@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711#issuecomment-2564553855
X-GitHub-Login: thundertheidiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This would be nice to get through, envision is currently broken, and i can't figure out a good way to override buildFHSEnv, most likely a skill issue on my part though.
> 
> Does it run some kind of arbitrary binaries? If no that would be very likely better to stick with autoPatchelfHook.

Yeah it's a build/setup tool for the FOSS virtual reality stack on linux, it compiles and runs a bunch of other projects.
