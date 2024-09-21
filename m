From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.psysh: fix hashes
Date: Sat, 21 Sep 2024 13:05:12 +0000
Message-ID: <343363.c2365179293@nixpkgs.nixlore.dev>
In-Reply-To: <343363@nixpkgs.nixlore.dev>
References: <343363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343363#issuecomment-2365179293
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is known and will be fixed with the new version of the PHP composer builder (v2). Sadly, the v2 of the builder is unstable at the moment, the issue is in Composer itself and I haven't had the time to carefully check it out yet.
