From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Wed, 08 Jan 2025 14:35:17 +0000
Message-ID: <368138.c2577825084@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2577825084
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What version of Nix do you use? Maybe you are on an old version, because your nixpkgs-review doesn't output one comment for all systems (that feature was added only half a year ago)

The reason it is doing one output for each system is because I am building in separate systems.

Nix version is not relevant anyway since indenpendent of the version we need to generate the same hash.

> Yes, everything still builds fine after running Nix GC. Also, `nom build .#rquickshare.pnpmDeps --rebuild` succeeds on aarch64-build-box.nix-community.org

Let's wait to see if ofborg builds correctly then. Wouldn't be the first time that I see those kind of hash issues. I think `pnpm` fetcher is introducing some impurities.
