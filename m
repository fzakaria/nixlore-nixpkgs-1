From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [backport staging-24.11] libuv and Node.js changes
Date: Thu, 26 Dec 2024 21:51:46 +0000
Message-ID: <368368.r2523505275@nixpkgs.nixlore.dev>
In-Reply-To: <368368@nixpkgs.nixlore.dev>
References: <368368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368368#pullrequestreview-2523505275
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this change f91efefb30ff3f324200c3c6b018135b2c6ead67 should be dropped as it will break x64 darwin on 24.11 (x64 darwin sdk was bumped to 11 on master but remains at 10.12 on 24.11)

[edit] the change has been dropped from this PR so all good here.
