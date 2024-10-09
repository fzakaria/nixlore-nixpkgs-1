From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mass pings be gone, code owners for all
Date: Wed, 09 Oct 2024 23:50:24 +0000
Message-ID: <347610.c2403632815@nixpkgs.nixlore.dev>
In-Reply-To: <347610@nixpkgs.nixlore.dev>
References: <347610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347610#issuecomment-2403632815
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whoa, that actually [does work](https://github.com/tweag/nixpkgs/blob/codeowners-switch/ci/OWNERS), very nice! I also verified it in [another repo](https://github.com/Infinisil-s-Test-Organization/test/blob/main/foo/OWNERS) because I couldn't believe it at first, but it really does work!

My intuition was that the component that handles the Linguist‐based syntax highlighting is distinct from the component that checks the syntax and handles displaying the warnings in the UI. Looks like I was right :)
