From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostscript crosscompile (to armv7l) is broken
Date: Sun, 08 Dec 2024 14:37:38 +0000
Message-ID: <362981.c2526098436@nixpkgs.nixlore.dev>
In-Reply-To: <362981@nixpkgs.nixlore.dev>
References: <362981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362981#issuecomment-2526098436
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gcoremans can you try the change in https://github.com/NixOS/nixpkgs/pull/363237 and test if the `gs` binary works on your arm machine?
