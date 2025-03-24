From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped: fix build with icu 75
Date: Mon, 24 Mar 2025 07:44:44 +0000
Message-ID: <392621.r2709426684@nixpkgs.nixlore.dev>
In-Reply-To: <392621@nixpkgs.nixlore.dev>
References: <392621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392621#pullrequestreview-2709426684
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me (see `nixpkgs-review` in https://github.com/NixOS/nixpkgs/pull/392621#issuecomment-2747001393).

As mentioned in https://github.com/NixOS/nixpkgs/issues/392552#issuecomment-2747165541, it's https://github.com/NixOS/nixpkgs/commit/009de0667f91d4bd46fe5a2aa70d8e1f325291da (https://github.com/NixOS/nixpkgs/pull/386191) which breaks it but this fix is probably even cleaner than trying to figure out the interaction with clang.

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
