From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.78.1 -> 1.78.3
Date: Mon, 15 Jan 2024 19:46:22 +0000
Message-ID: <279871.c1892695756@nixpkgs.nixlore.dev>
In-Reply-To: <279871@nixpkgs.nixlore.dev>
References: <279871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279871#issuecomment-1892695756
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vladimir suggested testing fresher `staging` that contains `mesa-23.3.3` and that makes that error to go away.

One more fix is needed for `gjs` to pass. It's a `pam` regression. Proposed fix as https://github.com/NixOS/nixpkgs/pull/281182
