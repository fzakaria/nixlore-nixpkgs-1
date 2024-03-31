From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/check-meta: Fix performance regressions introduced in #294347
Date: Sun, 31 Mar 2024 17:13:29 +0000
Message-ID: <300177.c2028828520@nixpkgs.nixlore.dev>
In-Reply-To: <300177@nixpkgs.nixlore.dev>
References: <300177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300177#issuecomment-2028828520
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i see. i am a little confused as https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2027940507 asked to look at the performance report and here you're saying the performance report doesn't matter because it doesn't check the meta attributes. so the performance report seems like it isn't applicable at all to changes in `check-meta.nix`. one would need to be generating a report with meta checking enabled. ok, so how would one generate a performance report while checking the meta attributes?

to perform checks locally, i run https://github.com/NixOS/ofborg?tab=readme-ov-file#running-meta-checks-locally though it is non-obvious to me how to generate a report as is done by the CI. Do you know how to generate the report? was that done on this change?

[edit] found https://github.com/NixOS/nix/issues/10256 which mentions `NIX_SHOW_STATS_PATH` and `NIX_SHOW_STATS`
