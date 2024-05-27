From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: relax users.mutableUsers requirement
Date: Mon, 27 May 2024 10:10:28 +0000
Message-ID: <314901.r2080570524@nixpkgs.nixlore.dev>
In-Reply-To: <314901@nixpkgs.nixlore.dev>
References: <314901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314901#pullrequestreview-2080570524
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't just relax this requirement. Currently, the immutability property of /etc guarantees the immutability of users. Without it, you don't have immutable users.
