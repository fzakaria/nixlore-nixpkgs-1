From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Thu, 10 Oct 2024 05:10:47 +0000
Message-ID: <347567.c2404039508@nixpkgs.nixlore.dev>
In-Reply-To: <347567@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#issuecomment-2404039508
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue the important thing is getting this merged to fix the broken builds; 11-100 additional rebuilds aren't worth blocking this PR.

As per usual, the aarch64-darwin tests have stalled; this PR should be ready for merge.
