From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: disable tests if isPower
Date: Sun, 21 Jan 2024 14:15:03 +0000
Message-ID: <282585.r1835353477@nixpkgs.nixlore.dev>
In-Reply-To: <282585@nixpkgs.nixlore.dev>
References: <282585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282585#pullrequestreview-1835353477
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm, on powerpc64 I also had to disable the tests.

Not sure if there's any one upstream issue we could point to, on powerpc64 I saw errors that were reported across several different issues…

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
