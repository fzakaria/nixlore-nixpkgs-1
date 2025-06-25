From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] gcsfuse: 2.5.1 -> 2.12.2
Date: Wed, 25 Jun 2025 18:02:58 +0000
Message-ID: <419977.c3005685967@nixpkgs.nixlore.dev>
In-Reply-To: <419977@nixpkgs.nixlore.dev>
References: <419977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419977#issuecomment-3005685967
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick fail is expected: the other branches are on go 1.24 (which is required) by default.
