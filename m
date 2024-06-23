From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] python3Packages.amaranth-soc: fix fetchFromGitHub hash stability
Date: Sun, 23 Jun 2024 17:46:20 +0000
Message-ID: <321799.c2185234643@nixpkgs.nixlore.dev>
In-Reply-To: <321799@nixpkgs.nixlore.dev>
References: <321799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321799#issuecomment-2185234643
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.amaranth-soc python310Packages.amaranth-soc python311Packages.amaranth-soc.passthru.tests python310Packages.amaranth-soc.passthru.tests
