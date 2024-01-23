From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 23 Jan 2024 21:51:34 +0000
Message-ID: <264621.c1906979043@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1906979043
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on top of the merge of the obs-studio update (by @CobaltCause), and am now using their libvpl package.

I made the new package `oneVPL-intel-gpu` follow the new pkgs/by-name convention, and it builds locally for me with `nix-build . -A oneVPL-intel-gpu`, so the [CI parseable check failure](https://github.com/NixOS/nixpkgs/actions/runs/7632197814/job/20791863781?pr=264621#step:5:13) is confusing to me. Is that check wrong, or did I do by-name incorrectly?
