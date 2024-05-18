From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Sat, 18 May 2024 09:28:39 +0000
Message-ID: <311912.c2118734966@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2118734966
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix, just like what I have in mind, requires a full rebuild of all Haskell packages. Given how close 24.05 is, we shouldn't unnecessarily cause these multi-day rebuilds to avoid delays.

I'm currently in the process of confirming that my change idea is sound. The quickest way for any of these changes to land is to batch it with the rebuild #312133 will cause either way (Hydra is kinda busy at the moment), so it won't necessarily go any quicker.

The problem is easy to work around, so I don't think it's too urgent.
