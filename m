From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fityk,xylib: fix cross / strictDeps build
Date: Sun, 05 Jan 2025 22:08:09 +0000
Message-ID: <370617.r2530970521@nixpkgs.nixlore.dev>
In-Reply-To: <370617@nixpkgs.nixlore.dev>
References: <370617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370617#pullrequestreview-2530970521
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds for me after removing swig from buildInputs and cherry-picking the `unbound` cross fix from staging (a36d820bab68e43bf841e45ed168dc6f38bdf83c)
