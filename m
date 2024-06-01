From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 267 -> 269
Date: Sat, 01 Jun 2024 21:08:15 +0000
Message-ID: <314683.c2143590281@nixpkgs.nixlore.dev>
In-Reply-To: <314683@nixpkgs.nixlore.dev>
References: <314683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314683#issuecomment-2143590281
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Proposed the fix upstream as https://salsa.debian.org/reproducible-builds/diffoscope/-/merge_requests/142

`269` release merged it. Updated to `269`. Had to add a `sourceRoot=./-269` workaround for a new https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378 issue.
