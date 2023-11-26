From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update moto and dependency py-partiql-parser to latest versions
Date: Sun, 26 Nov 2023 23:52:17 +0000
Message-ID: <269922.c1826943570@nixpkgs.nixlore.dev>
In-Reply-To: <269922@nixpkgs.nixlore.dev>
References: <269922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269922#issuecomment-1826943570
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the final thing would be to fix the attribute names in the commit messages. They lack the `python311Packages` namespace prefix, as `moto` and `py-partiql-parser` are not at top-level.
