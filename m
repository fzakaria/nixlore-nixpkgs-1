From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: boofuzz
Date: Fri, 18 Jul 2025 08:43:04 +0000
Message-ID: <425333.c3088562440@nixpkgs.nixlore.dev>
In-Reply-To: <425333@nixpkgs.nixlore.dev>
References: <425333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425333#issuecomment-3088562440
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `future` from `propagatedBuildInputs` is probably enough to fix it.
As of `0.4.2` it should not need it (could also remove `six`):
https://github.com/jtpereyda/boofuzz/pull/597
https://github.com/jtpereyda/boofuzz/commit/6254436de742102a0a6807cd0a161195ee5f2e66
