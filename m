From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 28 Jul 2025 12:31:17 +0000
Message-ID: <424162.c3127016826@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3127016826
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can send some fixups to staging, so have a look at 494c6fb60c7992d0d9b9f5c30b57f0c7e35f5e4a. I've prioritized to make the next `staging-next` rotation – also because the rebuild caused by 28c9c6eaa410598b3ba7ef4bb05e73048b66cf34 makes testing on this branch unnecessarily resource intensive.
