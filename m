From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Thu, 25 Jul 2024 18:12:58 +0000
Message-ID: <328272.c2251122279@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2251122279
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I have 2 commits that modify the actual nix code:

One that does the migration with minimal changes to the file structure and one that migrates the duplicate logic into `default.nix` and does some cleanup there (since we are able to read `biocVersion` from `default.nix` now)

I'll squash the two commits once the second commit approved.
