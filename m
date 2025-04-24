From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pkgs/top-level/stage.nix: add pkgsLLVMLibc"
Date: Thu, 24 Apr 2025 12:50:39 +0000
Message-ID: <401317.c2827506593@nixpkgs.nixlore.dev>
In-Reply-To: <401317@nixpkgs.nixlore.dev>
References: <401317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401317#issuecomment-2827506593
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging since the issue has been present since January, the fix in https://github.com/NixOS/nixpkgs/pull/375330 seems complicated to verify, and it doesn’t make sense to ship something broken in 25.05. Can always revert the revert if a more targeted adjustment is PR’d.
