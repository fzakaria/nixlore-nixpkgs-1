From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Allow streaming layered containers with non-root Nix store
Date: Mon, 26 Feb 2024 21:42:26 +0000
Message-ID: <282886.c1965346471@nixpkgs.nixlore.dev>
In-Reply-To: <282886@nixpkgs.nixlore.dev>
References: <282886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282886#issuecomment-1965346471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately we have to give ofborg a kick to make it test `dockerTools`. Let's see...

@ofborg build nixosTests.docker-tools
