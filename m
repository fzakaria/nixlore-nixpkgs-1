From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: add missing resampy dependency
Date: Fri, 01 Dec 2023 05:16:27 +0000
Message-ID: <269775.c1835475260@nixpkgs.nixlore.dev>
In-Reply-To: <269775@nixpkgs.nixlore.dev>
References: <269775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269775#issuecomment-1835475260
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilytrau Please review.

The test failure is due to `resampy` is broken on aarch64-linux, unrelated to this PR.
