From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AttributeError when running vimPluginUpdater
Date: Mon, 17 Jun 2024 14:01:25 +0000
Message-ID: <320151.c2173479399@nixpkgs.nixlore.dev>
In-Reply-To: <320151@nixpkgs.nixlore.dev>
References: <320151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320151#issuecomment-2173479399
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the `vim-plugin-names` file has been corrupted by [this PR](https://github.com/NixOS/nixpkgs/commit/3802a937da577a99662c86ba36398b588e501f59).

I’ll send a PR to fix this in a bit.
