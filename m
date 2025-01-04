From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: use passthru instead of // to expose rev and friends; fetchgit: support adding extra passthru values
Date: Sat, 04 Jan 2025 03:51:39 +0000
Message-ID: <370432.c2570036103@nixpkgs.nixlore.dev>
In-Reply-To: <370432@nixpkgs.nixlore.dev>
References: <370432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370432#issuecomment-2570036103
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does some of what I drafted as patch#2 in https://github.com/Mic92/nix-update/issues/281 and forgot about :+1:

One property I'd like for this PR to achieve is for `src.passthru` to be the same for both `forceFetchGit=false;` and `forceFetchGit=true;`
