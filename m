From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.9 -> 0.3.10
Date: Wed, 11 Sep 2024 18:27:04 +0000
Message-ID: <326867.c2344386702@nixpkgs.nixlore.dev>
In-Reply-To: <326867@nixpkgs.nixlore.dev>
References: <326867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326867#issuecomment-2344386702
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still trying to (slowly) dig into the problem to figure out what's going on. I'd say we can move ahead with this PR as it doesn't make anything worse from my perspective. If we need to pin cudaPackages or downgrade ollama we can do so separately.
