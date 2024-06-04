From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 267 -> 269
Date: Tue, 04 Jun 2024 06:03:46 +0000
Message-ID: <314683.c2146680172@nixpkgs.nixlore.dev>
In-Reply-To: <314683@nixpkgs.nixlore.dev>
References: <314683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314683#issuecomment-2146680172
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had to add a `sourceRoot=./-269` workaround for a new https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378 issue.

To make `nixpkgs` more resilient to directories with fancy root directory names proposed a few fixes as:
- https://github.com/NixOS/nixpkgs/pull/317106
