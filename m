From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etlegacy: refactor
Date: Sun, 17 Mar 2024 19:27:43 +0000
Message-ID: <296713.c2002588236@nixpkgs.nixlore.dev>
In-Reply-To: <296713@nixpkgs.nixlore.dev>
References: <296713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296713#issuecomment-2002588236
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Splitting assets into a separate package? I wouldn't object, although I'd like to understand the motivation.

Because of the `cc-by-nc-sa-30` license, the derivation is not cached and each update of `etlegacy` requires local compilation. I was wondering if we could optimize that.
