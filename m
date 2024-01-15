From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imv: fix build with `strictDeps = true;`
Date: Mon, 15 Jan 2024 13:40:28 +0000
Message-ID: <281042.c1892197634@nixpkgs.nixlore.dev>
In-Reply-To: <281042@nixpkgs.nixlore.dev>
References: <281042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281042#issuecomment-1892197634
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted by Puna on [matrix](https://matrix.to/#/%23dev%3Anixos.org/%24J2ejCrdOLugZk-SCWCrDxBBiFDkl7OIWTk4qpmgo1uQ), the correct fix is to move cmocka to buildInputs: because it's a library, not a build tool.
