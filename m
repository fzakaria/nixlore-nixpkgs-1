From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ucc` build failure on x86_64-linux as of `0c165dec`
Date: Tue, 09 Apr 2024 18:11:15 +0000
Message-ID: <302699.c2045812493@nixpkgs.nixlore.dev>
In-Reply-To: <302699@nixpkgs.nixlore.dev>
References: <302699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302699#issuecomment-2045812493
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is fallout from https://github.com/NixOS/nixpkgs/pull/301180 which has since been reverted.
