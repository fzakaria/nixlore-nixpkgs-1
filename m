From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Wed, 22 Jan 2025 14:47:31 +0000
Message-ID: <374977.c2607446043@nixpkgs.nixlore.dev>
In-Reply-To: <374977@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#issuecomment-2607446043
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many packages seemed to fail because selenium. Which is update on the python-update branch. Should we target this to 375144?

Yes, the packaging issue should be fixed in latest selenium release - https://github.com/SeleniumHQ/selenium/pull/14823
