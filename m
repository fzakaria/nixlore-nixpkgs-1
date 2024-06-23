From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amaranth-boards: fix fetchFromGitHub hash stability
Date: Sun, 23 Jun 2024 17:38:20 +0000
Message-ID: <321796.c2185219792@nixpkgs.nixlore.dev>
In-Reply-To: <321796@nixpkgs.nixlore.dev>
References: <321796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321796#issuecomment-2185219792
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python311Packages.amaranth-boards python312Packages.amaranth-boards python311Packages.amaranth-boards.passthru.tests python312Packages.amaranth-boards.passthru.tests
