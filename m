From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove `refs/tags/` from github release `meta.changelog`
Date: Fri, 01 Nov 2024 23:43:09 +0000
Message-ID: <353000.c2452725707@nixpkgs.nixlore.dev>
In-Reply-To: <353000@nixpkgs.nixlore.dev>
References: <353000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353000#issuecomment-2452725707
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

semantically the github release urls are derived from the git tag, which don't necessarily map cleanly from the version. In https://github.com/NixOS/nixpkgs/pull/338301 the idea of a `tag` input and output for `fetchFromGitHub` was brought up which I fully support, but in the meanwhile I believe this is the easiest treewide to consistently enforce.
