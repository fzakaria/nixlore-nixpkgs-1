From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_25.03_=E2=86=92_25.04?=
Date: Sat, 19 Apr 2025 13:13:26 +0000
Message-ID: <399298.c2816702542@nixpkgs.nixlore.dev>
In-Reply-To: <399298@nixpkgs.nixlore.dev>
References: <399298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399298#issuecomment-2816702542
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, looks good. Though I can only review so much, as the ejabberd nixos test is broken (even before this PR). Can you take a look and possibly fix it in a followup?

 I wonder whether this (and possibly more) should be backported to current stable (24.11), I assume it's affected too.
