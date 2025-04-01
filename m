From: "supinie" <supinie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 08:30:30 +0000
Message-ID: <395109.r2731908065@nixpkgs.nixlore.dev>
In-Reply-To: <395109@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#pullrequestreview-2731908065
X-GitHub-Login: supinie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @OluchiTheAnalyst, thanks for the PR!

I've left a small comment in the `package.nix`, it is a shame that upstream have removed the `Cargo.lock` - I will look into seeing if I can push a commit upstream but they may be reluctant for a minor version bump as well :(

Please may we also split the maintainer change into a separate commit (can stay in this PR), though it may be better to move the docs changes to a different PR? NB: I have never made any changes to docs, someone with more experience may want to weigh in here.

edit: @eljamm beat me to it whilst I was writing this!
