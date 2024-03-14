From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.11] libmodsecurity: 3.0.10 -> 3.0.12
Date: Thu, 14 Mar 2024 06:52:14 +0000
Message-ID: <295313.r1935810826@nixpkgs.nixlore.dev>
In-Reply-To: <295313@nixpkgs.nixlore.dev>
References: <295313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295313#pullrequestreview-1935810826
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes looks good and tests are passing. Thanks for dealing with it, I completely missed the notification about the failure of the automated backport automation after merging the 3.0.11 -> 3.0.12 upgrade.

Result of `nixpkgs-review pr 295313` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- libmodsecurity
- libmodsecurity.dev
- tengine

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
