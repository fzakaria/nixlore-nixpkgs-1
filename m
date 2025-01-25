From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 6.8.0 -> 6.9.0
Date: Sat, 25 Jan 2025 16:20:45 +0000
Message-ID: <376732.c2614018849@nixpkgs.nixlore.dev>
In-Reply-To: <376732@nixpkgs.nixlore.dev>
References: <376732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376732#issuecomment-2614018849
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have broken ofborg's building ability with #373920. Extending the timeout doesn't appear to change anything. :/

I successfully built all tests for x86_64-linux and aarch64-linux locally.
