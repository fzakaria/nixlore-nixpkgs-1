From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Composable phases
Date: Sun, 17 Mar 2024 18:13:57 +0000
Message-ID: <296544.c2002562357@nixpkgs.nixlore.dev>
In-Reply-To: <296544@nixpkgs.nixlore.dev>
References: <296544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296544#issuecomment-2002562357
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible solution: replace `buildPhase=pypaBuildPhase` with `postBuildHooks+=(pypaBuildPhase)`

would likely need other changes too.
