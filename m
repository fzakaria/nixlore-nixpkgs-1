From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amberol: 0.10.3 -> 2024.1
Date: Tue, 24 Sep 2024 11:36:56 +0000
Message-ID: <344195.r2324958034@nixpkgs.nixlore.dev>
In-Reply-To: <344195@nixpkgs.nixlore.dev>
References: <344195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344195#pullrequestreview-2324958034
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you're already modernising the package, I'd also recommend removing the `with lib;` from `meta`.
