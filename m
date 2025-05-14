From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixosTests.{lomiri-*,teleports}: Fix OCR
Date: Wed, 14 May 2025 20:12:47 +0000
Message-ID: <406759.c2881441494@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759#issuecomment-2881441494
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm usually *really* not a fan of self-merging PRs when GitHub hasn't switched to counting the time since the last unreviewed change in weeks yet… But this PR only affects VM tests that I maintain and nobody else looks at / has to care about, and the changes only really consist of making sure apps are on-screen and in fullscreen before starting OCR. And I really need this to properly test bumps to Lomiri components. I *think* this should be fine…
