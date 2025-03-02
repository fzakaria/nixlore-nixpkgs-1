From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: support zstd and none as compression methods
Date: Sun, 02 Mar 2025 23:43:06 +0000
Message-ID: <376365.c2692971685@nixpkgs.nixlore.dev>
In-Reply-To: <376365@nixpkgs.nixlore.dev>
References: <376365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376365#issuecomment-2692971685
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should remain xz probably to avoid breaking the setup of downstream users or at the very least have an addition to the changelog.

The default was changed because of the two factors mentioned in the PR message: 1) `zstd` has been supported in Nix for a long time now, and 2) the performance difference is huge. Because of this I felt that `zstd` is the best default for users.

The release notes entry sounds good though, PR here: https://github.com/NixOS/nixpkgs/pull/386506
