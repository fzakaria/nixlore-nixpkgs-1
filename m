From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdarr-server: init at 2.25.01
Date: Fri, 18 Apr 2025 06:26:24 +0000
Message-ID: <344525.c2814651702@nixpkgs.nixlore.dev>
In-Reply-To: <344525@nixpkgs.nixlore.dev>
References: <344525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344525#issuecomment-2814651702
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @Peronia It appears you solved the one issue (https://github.com/HaveAGitGat/Tdarr/issues/1182) with a symlink.
I don't see why that `patch` can't just be included in the nix package? Unless I am missing something?
