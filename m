From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3pkgs: Add missing maintainers field
Date: Wed, 21 Aug 2024 19:41:09 +0000
Message-ID: <334527.c2302880877@nixpkgs.nixlore.dev>
In-Reply-To: <334527@nixpkgs.nixlore.dev>
References: <334527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334527#issuecomment-2302880877
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We recently removed those, so we need to reach some consensus before merging this PR.

AFAIK, thoses packages never had `maintainer = [ ... ]` since they have been added to nixpkgs, I think you are confusing with the `with lib.maintainers;` statement that was removed?
