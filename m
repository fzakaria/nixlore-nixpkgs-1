From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: fix build with clang 12+
Date: Sat, 18 Nov 2023 03:29:44 +0000
Message-ID: <268190.r1738182209@nixpkgs.nixlore.dev>
In-Reply-To: <268190@nixpkgs.nixlore.dev>
References: <268190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268190#pullrequestreview-1738182209
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

linux builds are cached and this fixes darwin.

---

Result of `nixpkgs-review pr 268190` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- difftastic

-----

Result of `nixpkgs-review pr 268190` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- difftastic

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
