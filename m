From: "gjhenrique" <gjhenrique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add onelogin and onelogin-aws-assume-role python libraries
Date: Sun, 13 Apr 2025 18:05:26 +0000
Message-ID: <397946.c2800057148@nixpkgs.nixlore.dev>
In-Reply-To: <397946@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946#issuecomment-2800057148
X-GitHub-Login: gjhenrique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. I somehow missed the naming commit part :sweat_smile:

1. I renamed the commits for each package to have its own commit

2. Using `rev` resulted in the error, so I reverted the code back to `tag`

```
       error: function 'anonymous lambda' called without required argument 'rev'
       at /nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source/pkgs/build-support/fetchgithub/default.nix:4:1:
            3| lib.makeOverridable (
            4| { owner, repo, rev, name ? "source"
             | ^
            5| , fetchSubmodules ? false, leaveDotGit ? null

```
