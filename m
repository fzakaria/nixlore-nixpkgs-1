From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.commitizen: Add library along with binary
Date: Wed, 24 Jul 2024 16:53:50 +0000
Message-ID: <329638.c2248487241@nixpkgs.nixlore.dev>
In-Reply-To: <329638@nixpkgs.nixlore.dev>
References: <329638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329638#issuecomment-2248487241
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your commit message didn't trigger automatically the ofborg CI.
I launched it manually using the "ofborg build" command.

Your commit message should be:

> python312Packages.commitizen: Add library along with binary

so that Ofborg CI automatically detects the built package.

See https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building
