From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-chickadee: init at 0.10.0
Date: Thu, 18 Jan 2024 05:54:04 +0000
Message-ID: <275493.r1828889542@nixpkgs.nixlore.dev>
In-Reply-To: <275493@nixpkgs.nixlore.dev>
References: <275493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275493#pullrequestreview-1828889542
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

Sorry for holding this up so long. I didn't quite figure out the problem, but I know that something in my nixos config modifies my path in a way that breaks guile-chickadee. Using a pure shell works so the package is fine.

Reviewed-by: Janik-Haag <Janik-Haag@users.noreply.github.com>
