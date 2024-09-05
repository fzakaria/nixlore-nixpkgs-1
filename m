From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.graphite: remove `with lib;`
Date: Thu, 05 Sep 2024 18:01:58 +0000
Message-ID: <339095.r2283752470@nixpkgs.nixlore.dev>
In-Reply-To: <339095@nixpkgs.nixlore.dev>
References: <339095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339095#pullrequestreview-2283752470
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A nixosTests.graphite` fails, but it also fails on master.

I didn't spot any defects in this review textually, but it would be great to fix the test (maybe as a precursor.)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
