From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gowall: 0.2.0 > 0.2.1
Date: Tue, 22 Apr 2025 17:57:22 +0000
Message-ID: <398764.c2822072938@nixpkgs.nixlore.dev>
In-Reply-To: <398764@nixpkgs.nixlore.dev>
References: <398764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398764#issuecomment-2822072938
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's interesting, in those cases I'd kind of refer to https://github.com/nixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
where we should split commits into different logical units, which makes sense, i.e you add yourself to the maintainers list and create a package, those should be 2 different commits but for the same package I personally don't think are separate logical units.
which also depending on the merge strategy used it may even help keeping the history a bit more cleaner although it is kind of rough with the amount of commits we have.
You could also refer to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions for pkgs
