From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Mon, 19 Feb 2024 18:31:04 +0000
Message-ID: <288149.c1952996895@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#issuecomment-1952996895
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I'm with @sternenseemann on a turbogit part of the PR (https://github.com/NixOS/nixpkgs/pull/288149#discussion_r1494872400)

Imo it would be a bit better to first role out warning rather than do hard remove. I don't expect this to be common dependency but I feel we have some responsibility toward downstreams and going through even short warning / deprecation period seems more systematic to me.

This is not a hill I'm willing to die on but my vote goes towards keeping legacy version for now just so we can keep turbogit and putting warning in place. We can follow with hard removal after (even short) period of time.
