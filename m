From: "DamitusThyYeetus123" <DamitusThyYeetus123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Tue, 23 Sep 2025 04:56:01 +0000
Message-ID: <404962.c3322411565@nixpkgs.nixlore.dev>
In-Reply-To: <404962@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#issuecomment-3322411565
X-GitHub-Login: DamitusThyYeetus123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.42.0 switches to using uv as a package manager, i'm working on moving this package to uv too. Will PR the fork once I have a working 1.42.0 build.

EDIT: Looks like v1.42.0 doesn't use UV, but the next version will. Either way, i'll write the updated package to support uv when that change comes.
