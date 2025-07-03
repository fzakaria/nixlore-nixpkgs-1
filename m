From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add openssh to PATH, refactor
Date: Thu, 03 Jul 2025 21:37:39 +0000
Message-ID: <422189.c3033747692@nixpkgs.nixlore.dev>
In-Reply-To: <422189@nixpkgs.nixlore.dev>
References: <422189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422189#issuecomment-3033747692
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @dotlambda here. That should be patched out as backrest should be using the version it's built with under nixpkgs (if you want a different one you can always `backrest.override { restic = ... }`). I assumed this was the underlying cause of the problem. I'll remove the fixes tag for now; it could fix that issue when combined with such a patch. At least this should solve the problem with plain `restic` on the commandline.
