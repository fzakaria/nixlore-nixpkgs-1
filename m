From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testresources: 2.0.1 -> 2.0.2
Date: Sat, 24 May 2025 22:08:31 +0000
Message-ID: <406678.r2866525625@nixpkgs.nixlore.dev>
In-Reply-To: <406678@nixpkgs.nixlore.dev>
References: <406678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406678#pullrequestreview-2866525625
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `python312Packages.launchpadlib` (ModuleNotFoundError: No module named 'pbr').
