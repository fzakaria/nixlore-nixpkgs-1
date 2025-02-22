From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquid-dsp: don't leak impure builder cpu extensions into the build
Date: Sat, 22 Feb 2025 23:42:59 +0000
Message-ID: <384350.r2635353324@nixpkgs.nixlore.dev>
In-Reply-To: <384350@nixpkgs.nixlore.dev>
References: <384350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384350#pullrequestreview-2635353324
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested that `liquid-dsp` and all dependencies (`cubicsdr`, `inspectrum`, `fm_tune`) build and seem to function correctly now. Also verified in the build log that the portable sources are being referenced. Approving, thanks!

Reviewed-by: lasandell <lasandell@users.noreply.github.com>
