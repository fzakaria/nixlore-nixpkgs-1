From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.myst-parser: 2.0.0 -> 3.0.1
Date: Thu, 23 May 2024 12:04:13 +0000
Message-ID: <313349.c2126940884@nixpkgs.nixlore.dev>
In-Reply-To: <313349@nixpkgs.nixlore.dev>
References: <313349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313349#issuecomment-2126940884
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From experience, I'd say we have to run this through python-updates, because lots of fixtures in various packages depend on what myst-parser outputs.

I'll pull it in, when a python-updates run is happening.
