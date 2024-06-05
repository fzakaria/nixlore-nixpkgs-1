From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mujoco: 3.1.5 -> 3.1.6
Date: Wed, 05 Jun 2024 09:42:25 +0000
Message-ID: <317365.c2149353115@nixpkgs.nixlore.dev>
In-Reply-To: <317365@nixpkgs.nixlore.dev>
References: <317365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317365#issuecomment-2149353115
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No comments on changes, but perhaps add self to list of maintainers? I haven't worked with mujoco as of recent.

I've been thinking about how we manage the pinned deps. Very manual process to check if they are updated. Easy to miss a change. Is it feasible to extract the revs from the source? I'd imagine listing these in a dedicated file rather than inline throughout CMake scripts would be beneficial. Perhats that can be argued for upstream.
