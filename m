From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 13:59:53 +0000
Message-ID: <307184.r2027100313@nixpkgs.nixlore.dev>
In-Reply-To: <307184@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#pullrequestreview-2027100313
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add an extra comment to the two conditionals (`!lib.versionAtLeast release_version "16"` and `lib.versionAtLeast release_version "16"`) noting that the other versions have a different way of achieving the same, so that readers of the code will be able to connect the dots?
