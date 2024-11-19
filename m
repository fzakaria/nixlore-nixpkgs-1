From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: improve overridability of entire package set
Date: Tue, 19 Nov 2024 23:20:15 +0000
Message-ID: <339912.c2486953352@nixpkgs.nixlore.dev>
In-Reply-To: <339912@nixpkgs.nixlore.dev>
References: <339912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339912#issuecomment-2486953352
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we do the `overrideFilterSrc` in a different PR? Only because I am not sure the `makeOverridable` in `mkDerivation` was ever a good idea.

Otherwise looks good.
