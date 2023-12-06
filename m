From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Wed, 06 Dec 2023 07:24:12 +0000
Message-ID: <268130.c1842234505@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#issuecomment-1842234505
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error in `psycopg` is related to flaky tests, they sometimes fail, sometimes not. Fix in progress: https://github.com/psycopg/psycopg/pull/693 & https://github.com/NixOS/nixpkgs/issues/271926
