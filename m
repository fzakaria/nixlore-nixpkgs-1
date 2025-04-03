From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add usrBinEnv setup hook for running scripts with `#!/usr/bin/env` shebang during build without patching them
Date: Thu, 03 Apr 2025 15:16:41 +0000
Message-ID: <319420.c2776143851@nixpkgs.nixlore.dev>
In-Reply-To: <319420@nixpkgs.nixlore.dev>
References: <319420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319420#issuecomment-2776143851
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be a possibility to add to the sandbox environment the usual `/use/bin/env` path at a nix level?
