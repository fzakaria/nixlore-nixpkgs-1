From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nxpmicro-mfgtools
Date: Sat, 28 Oct 2023 18:47:37 +0000
Message-ID: <264006.c1783895843@nixpkgs.nixlore.dev>
In-Reply-To: <264006@nixpkgs.nixlore.dev>
References: <264006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264006#issuecomment-1783895843
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A side-effect of two conflicting merges:
- https://github.com/NixOS/nixpkgs/pull/261251
- https://github.com/NixOS/nixpkgs/pull/260539

Proposed patch drop as https://github.com/NixOS/nixpkgs/pull/264012 as a possible fix.
