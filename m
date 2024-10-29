From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyuv
Date: Tue, 29 Oct 2024 10:29:19 +0000
Message-ID: <331474.c2443831446@nixpkgs.nixlore.dev>
In-Reply-To: <331474@nixpkgs.nixlore.dev>
References: <331474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331474#issuecomment-2443831446
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, the Darwin SDK refactor in `staging-next` solved this issue too: https://hydra.nixos.org/build/276118281

So once the current staging cycle completes, this can be closed I think.
