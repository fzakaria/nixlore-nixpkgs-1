From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging 24.11]: libical: 3.0.18 -> 3.0.20
Date: Wed, 19 Mar 2025 14:53:47 +0000
Message-ID: <389004.c2736938787@nixpkgs.nixlore.dev>
In-Reply-To: <389004@nixpkgs.nixlore.dev>
References: <389004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389004#issuecomment-2736938787
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch is correct, but cherry-picking for backports should be done with `-x`, so that you record from which commit the backport happened.  That's documented in
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes
