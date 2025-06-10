From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] init: icann-rdap
Date: Tue, 10 Jun 2025 11:39:13 +0000
Message-ID: <415265.c2958845675@nixpkgs.nixlore.dev>
In-Reply-To: <415265@nixpkgs.nixlore.dev>
References: <415265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415265#issuecomment-2958845675
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth 
thanks for posting your build results. It looks like the test fails due to not being able to create some directories.
https://github.com/icann/icann-rdap/blob/376f1bcd4ce00d19c44aa318473491b7d78ac395/icann-rdap-cli/src/dirs/fcbs.rs#L114
Is this a nix-darwin limitation? Or is this a limitation of your build host?
