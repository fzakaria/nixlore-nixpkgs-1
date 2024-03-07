From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hercules-ci-cnix-store: nix_2_16 -> nix_2_18
Date: Thu, 07 Mar 2024 13:53:41 +0000
Message-ID: <294051.c1983554511@nixpkgs.nixlore.dev>
In-Reply-To: <294051@nixpkgs.nixlore.dev>
References: <294051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294051#issuecomment-1983554511
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why bump this now?

Cachix no longer builds on master and release-23.11, due to Nix 2.16 being marked as insecure (https://github.com/NixOS/nix/security/advisories/GHSA-2ffj-w4mj-pg37).

If this PR is not viable, I'll create a PR to remove Cachix from the release-critical jobs.
