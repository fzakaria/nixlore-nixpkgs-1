From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.numcodecs: 0.13.0 -> 0.13.1
Date: Wed, 30 Oct 2024 17:00:55 +0000
Message-ID: <352309.c2447816533@nixpkgs.nixlore.dev>
In-Reply-To: <352309@nixpkgs.nixlore.dev>
References: <352309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352309#issuecomment-2447816533
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hydrus` is the only real regression according to `hydra-check` (a single test was failing). Now I updated it and it works. Will merge in a few days.. (Giving time to @evanjs & @dali99 to respond, although it is a trivial update).
