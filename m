From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add missing dependencies to update script
Date: Mon, 05 May 2025 15:35:47 +0000
Message-ID: <404392.c2851392259@nixpkgs.nixlore.dev>
In-Reply-To: <404392@nixpkgs.nixlore.dev>
References: <404392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404392#issuecomment-2851392259
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This script requires go. Makes sense.

Exactly. This is the downside of using the upstream `version.sh` script, it's harder to keep track of which dependencies are needed, and the update script uses variables that don't seem to be set. However, it's also the most reliable and quickest way to get component versions, so I think it's worth the tradeoff.
