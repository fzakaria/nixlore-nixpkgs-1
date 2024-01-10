From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: init at unstable-2024-01-05
Date: Wed, 10 Jan 2024 02:46:14 +0000
Message-ID: <269971.c1884104524@nixpkgs.nixlore.dev>
In-Reply-To: <269971@nixpkgs.nixlore.dev>
References: <269971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269971#issuecomment-1884104524
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed review comments to move the override into the ansel expression, enabled `strictDeps`, cleaned up some deps, updated to a more recent commit, and added `passthru.updateScript`. Please let me know if there's any other improvements to be made.
