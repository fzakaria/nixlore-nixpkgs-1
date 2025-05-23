From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Fri, 23 May 2025 14:26:57 +0000
Message-ID: <410179.c2904607871@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2904607871
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a commit to temporarily keep OpenGL broken on Darwin so that this does not cause a bunch of rebuilds.

However, if this is approved for backport, I plan to ask about build capacity with the hope of dropping that commit, because it looks like the release will already be delayed by Hydra until tomorrow anyway, and releasing 25.05 with broken SDL on Darwin seems quite bad to me. The totals reported by the GHA eval were 3 rebuilds on Linux and 1230 on Darwin.
