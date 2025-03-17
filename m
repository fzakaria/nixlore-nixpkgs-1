From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] build(deps): bump cachix/install-nix-action from 30 to 31
Date: Mon, 17 Mar 2025 15:07:36 +0000
Message-ID: <390690.c2729884792@nixpkgs.nixlore.dev>
In-Reply-To: <390690@nixpkgs.nixlore.dev>
References: <390690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390690#issuecomment-2729884792
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we might need to revert this. Eval is failing on the main branch since merge.
