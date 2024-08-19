From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] phosh: 0.39.0 -> 0.41.0, feedbackd: 0.2.0 -> 0.4.1, squeekboard: 1.38.0 -> 1.41.0, gmobile: init at 0.2.1
Date: Mon, 19 Aug 2024 22:14:02 +0000
Message-ID: <329938.c2297558598@nixpkgs.nixlore.dev>
In-Reply-To: <329938@nixpkgs.nixlore.dev>
References: <329938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329938#issuecomment-2297558598
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `"-Dtests=${lib.boolToString finalAttrs.finalPackage.doCheck}"` and seems to work. Prefer keeping the diff small here so no refactoring
