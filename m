From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Sat, 07 Sep 2024 01:26:26 +0000
Message-ID: <285941.c2334987355@nixpkgs.nixlore.dev>
In-Reply-To: <285941@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#issuecomment-2334987355
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilikefrogs101 take a look at https://github.com/corngood/nixpkgs/commit/4469d5a1ec965c132b75fdf4680732bab549d595

This is on top of your commit, rebased on recent master.

The dotnet-sdk hooks take care of most of the nuget configuration now.  I plan on making it even easier to add nuget deps to an existing derivation (i.e. replace most of what `make-deps.sh` and `make-deps.nix` are doing), but for now this should work.
