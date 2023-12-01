From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: 29.1.3 -> 30.0.0
Date: Fri, 01 Dec 2023 23:02:31 +0000
Message-ID: <269008.c1836891098@nixpkgs.nixlore.dev>
In-Reply-To: <269008@nixpkgs.nixlore.dev>
References: <269008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269008#issuecomment-1836891098
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The obs-replay-source build failure is probably still due to the uthash vendoring issue that surfaced here:

https://github.com/NixOS/nixpkgs/pull/252191#issuecomment-1801385157

I sadly have no intel as to *how* to fix that, just wanted to inform.
