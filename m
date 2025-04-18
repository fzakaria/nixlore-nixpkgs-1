From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OCaml: default to version 5.3
Date: Fri, 18 Apr 2025 23:10:19 +0000
Message-ID: <397478.r2779605499@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478#pullrequestreview-2779605499
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All the failures are already happening on master. diffoscope was the only odd one out, but a check of its build yielded the same failure on master.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
