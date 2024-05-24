From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-play-none: init at 0-unstable-2022-12-15
Date: Fri, 24 May 2024 06:38:58 +0000
Message-ID: <314116.r2075947014@nixpkgs.nixlore.dev>
In-Reply-To: <314116@nixpkgs.nixlore.dev>
References: <314116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314116#pullrequestreview-2075947014
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should copy (or `install` the files instead of linking, so we can patch the `#!/bin/bash` shebang in `launch.sh`.
