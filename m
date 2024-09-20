From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cantools: 39.4.5 -> 39.4.8
Date: Fri, 20 Sep 2024 04:58:00 +0000
Message-ID: <343166.r2317266145@nixpkgs.nixlore.dev>
In-Reply-To: <343166@nixpkgs.nixlore.dev>
References: <343166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343166#pullrequestreview-2317266145
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `propagatedBuildInputs` with `dependencies` and `passthru.optional-dependencies` with `optional-dependencies`.
