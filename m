From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor icu and init 74.2
Date: Wed, 21 Feb 2024 15:40:51 +0000
Message-ID: <290266.c1956992056@nixpkgs.nixlore.dev>
In-Reply-To: <290266@nixpkgs.nixlore.dev>
References: <290266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290266#issuecomment-1956992056
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am tempted to say that once the PR against staging is open, we might ask ofBorg to build at least something that has tests and depends on ICU, then ask people most recently having merged staging-next about the recommended procedure here.

The total number of packages caring to pin an ICU version right now looks around 25; direct rev-deps are above 200, and then transitive rev-deps include Qt and GTK so basically all the GUI stuff is dependent.

Usually either the impact is more narrow, or it is deeper (e.g. glibc updates)…
