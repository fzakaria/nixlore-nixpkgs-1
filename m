From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_22: 22.4.1 -> 22.5.1
Date: Sun, 21 Jul 2024 10:08:28 +0000
Message-ID: <327967.c2241553587@nixpkgs.nixlore.dev>
In-Reply-To: <327967@nixpkgs.nixlore.dev>
References: <327967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327967#issuecomment-2241553587
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to what @tie said, if I have to add some changes that will impact the other Node.js versions (e.g. in this very PR, if the change suggested in https://github.com/NixOS/nixpkgs/pull/327967#discussion_r1683702758 lands upstream, it would have impact on all three versions of Node.js who are currently using `use-correct-env-in-tests.patch`), it's more convenient to not have to do the dance to change the base branch.
