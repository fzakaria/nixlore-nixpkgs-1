From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: migrate to PCRE2
Date: Mon, 26 May 2025 10:34:12 +0000
Message-ID: <411070.r2867985812@nixpkgs.nixlore.dev>
In-Reply-To: <411070@nixpkgs.nixlore.dev>
References: <411070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411070#pullrequestreview-2867985812
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All reverse dependencies still build successfully, and regular expressions do still work. All the patches are merged upstream, fetching them is fine. `pkgsCross` also still works (the `*-config` can be brittle on cross but seems to work just fine). Good work!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
