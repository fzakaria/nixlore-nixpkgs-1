From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: Fix performance regressions introduced in #294347
Date: Sun, 31 Mar 2024 13:33:43 +0000
Message-ID: <300177.c2028742494@nixpkgs.nixlore.dev>
In-Reply-To: <300177@nixpkgs.nixlore.dev>
References: <300177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300177#issuecomment-2028742494
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change doesn't appear to have any effect. the cpu improvement of -%0.46 seems to be just noise. source: look at the performance improvements of the automated r-ryantm version updates that are basically an eval no-op and this is well in the range of those no-op change.
