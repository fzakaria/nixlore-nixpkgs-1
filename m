From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradia: init at 1.4.3
Date: Tue, 10 Jun 2025 07:20:53 +0000
Message-ID: <414010.c2957953709@nixpkgs.nixlore.dev>
In-Reply-To: <414010@nixpkgs.nixlore.dev>
References: <414010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414010#issuecomment-2957953709
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. Then my guess is on a library mismatch betweehn your pyproject toml and what is in nixpkgs (we mostly ignore pyproject toml). That said, we did not need relaxDeps here, so in theory these versions are allowed. One would have to now go and compare the dep versions between flatpak and nix i guess. Or read the code and look at the call, see what it takes to make it happy.
