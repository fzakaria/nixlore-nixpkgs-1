From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Sat, 25 May 2024 18:29:43 +0000
Message-ID: <305316.c2131385811@nixpkgs.nixlore.dev>
In-Reply-To: <305316@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#issuecomment-2131385811
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You feel like opening a new PR once things have settled down? I can help too if need be, feels a bit cheap telling you what is or isn't a good idea and then not do anything.
And fwiw 24.05 branchoff has happened wednesday, so unstable is open for breaking changes again. The way i see it, i'd probably just end up packaging the `unstable-2024-05-25` xonsh version and be done with it until a proper upstream release comes that contains the nix fixes, while keeping/cherry-picking your nice module improvements.
