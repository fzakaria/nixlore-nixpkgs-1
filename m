From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] python3Packages.amaranth-boards: fix fetchFromGitHub hash stability
Date: Sun, 23 Jun 2024 17:38:24 +0000
Message-ID: <321797.c2185219874@nixpkgs.nixlore.dev>
In-Reply-To: <321797@nixpkgs.nixlore.dev>
References: <321797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321797#issuecomment-2185219874
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.amaranth-boards python312Packages.amaranth-boards python311Packages.amaranth-boards.passthru.tests python312Packages.amaranth-boards.passthru.tests
