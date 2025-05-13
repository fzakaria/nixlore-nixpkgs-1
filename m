From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: crashes on launch on aarch64-darwin
Date: Tue, 13 May 2025 13:10:50 +0000
Message-ID: <404821.c2876464907@nixpkgs.nixlore.dev>
In-Reply-To: <404821@nixpkgs.nixlore.dev>
References: <404821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404821#issuecomment-2876464907
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recommend using my branch directly in your nix configs.
I just recommend running `nix run github:TomaSajt/nixpkgs/logseq__#logseq`
(`logseq__` is the PR's branch name)
