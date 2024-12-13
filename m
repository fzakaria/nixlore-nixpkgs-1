From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add missing fonttools dependency
Date: Fri, 13 Dec 2024 12:26:45 +0000
Message-ID: <337512.r2502186148@nixpkgs.nixlore.dev>
In-Reply-To: <337512@nixpkgs.nixlore.dev>
References: <337512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337512#pullrequestreview-2502186148
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@71zenith This PR needs to be rebased on master for the new `by-name` file structure. Also, in #338867 (created shortly after this PR), `fonttools` was added to the check dependencies, but that should be removed in this PR as well (after rebasing), since it is a full runtime dependency.

See my commit here that I made before I realized that there was already a PR for this issue: https://github.com/NixOS/nixpkgs/commit/419b631de5728f002c76cdd55611de08b582eeb3.
