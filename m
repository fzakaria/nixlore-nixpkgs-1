From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: allow fetching unaccepted changes if the URL is stable
Date: Sat, 26 Apr 2025 10:51:51 +0000
Message-ID: <401863.c2832031094@nixpkgs.nixlore.dev>
In-Reply-To: <401863@nixpkgs.nixlore.dev>
References: <401863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401863#issuecomment-2832031094
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

“Nothing up my sleeve” number: https://github.com/NixOS/nixpkgs/pull/54321. PR from 2019, the first commit in the force‐push event is a 404. Also true of https://github.com/NixOS/nixpkgs/pull/123456 from 2021, and https://github.com/NixOS/nixpkgs/pull/234581 from 2023 (had to increment until I found a PR with a force push).

GitHub do routinely run garbage collection; IIRC they state somewhere that it happens every 50 pushes. If they started explicitly retaining force‐pushed PR commits at some point, it would have to have been within the past couple of years, and I haven’t seen anything suggesting it’s changed.
