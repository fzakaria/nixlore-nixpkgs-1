From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.53.1 -> 1.54.1
Date: Sat, 12 Jul 2025 04:37:27 +0000
Message-ID: <424342.c3064671571@nixpkgs.nixlore.dev>
In-Reply-To: <424342@nixpkgs.nixlore.dev>
References: <424342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424342#issuecomment-3064671571
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@guylamar2006 playwright must be updated by this script https://github.com/NixOS/nixpkgs/blob/12cb0d4a136cba28db44235f749df06f92b643ff/pkgs/development/python-modules/playwright/update.sh 
The script lookups latest python playwright version and then extracts playwright driver version from it. This way we can be sure that python package is compatible with the driver.

We need to wait when python package is updated to 1.54 https://github.com/microsoft/playwright-python/releases
