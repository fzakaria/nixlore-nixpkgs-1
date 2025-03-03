From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Mon, 03 Mar 2025 15:49:44 +0000
Message-ID: <386757.c2694827112@nixpkgs.nixlore.dev>
In-Reply-To: <386757@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#issuecomment-2694827112
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee ~~I've been working on this and refactoring a bit more, but I'm still unable to override `vendorHash` using `<derivation>.overrideAttrs { vendorHash = "foo"; };`~~

 Do you mind having a look and let me know any improvements/simplification?
