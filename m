From: "roosen" <roosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript crosscompile (to armv7l) is broken
Date: Mon, 17 Mar 2025 09:51:24 +0000
Message-ID: <362981.c2728839256@nixpkgs.nixlore.dev>
In-Reply-To: <362981@nixpkgs.nixlore.dev>
References: <362981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362981#issuecomment-2728839256
X-GitHub-Login: roosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same issue from a buildroot cross-compile build armv7a. Buildroot [upgraded](https://gitlab.com/buildroot.org/buildroot/-/commit/80a96821f73eec111f7e93f9de4059deca42dc27) from ghostscript v10.03.1 to 10.04.0. This issue is not reproducible with v10.03.1, reverting the [buildroot patch](https://gitlab.com/buildroot.org/buildroot/-/commit/80a96821f73eec111f7e93f9de4059deca42dc27) solves the issue. I tried the suggested change in #363237, but unfortunately did not solve the issue.
