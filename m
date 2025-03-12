From: "brandtkeller" <brandtkeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Wed, 12 Mar 2025 12:27:21 +0000
Message-ID: <388272.c2717724461@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#issuecomment-2717724461
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Source builds are generally preferred.

Interesting! I am willing to revert back to source builds. Is there a good reference for why source builds are preferred? 

My intuition as a maintainer of the project was that building from source here was potentially extending the room for error within the supply chain - versus the provenance of the officially published artifacts.
