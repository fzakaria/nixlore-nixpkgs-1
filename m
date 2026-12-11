From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 06:47:31 +0000
Message-ID: <600612.r6294280329@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612#pullrequestreview-6294280329
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211064731.QlB4xtvg8pjUlqkkllBsag-JXpdHtHx8jDlXUsuyg50@z>

@imnotpoz Evaluating lib.lists.intersectLists lib.platforms.linux lib.platforms.x86 gives [ "x86_64-linux" "i686-linux" ]. Since i686 is presumably not an intended target, I'd prefer hardcoding [ "x86_64-linux" ].
