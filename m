From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: passthru outputBin as `bin`
Date: Fri, 20 Jun 2025 12:43:40 +0000
Message-ID: <418424.c2991449010@nixpkgs.nixlore.dev>
In-Reply-To: <418424@nixpkgs.nixlore.dev>
References: <418424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418424#issuecomment-2991449010
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i want to redo this. It's not as clean as i want it given that i discovered the self-documenting pattern `passthru.bin = finalAttrs.finalPackage.${finalAttrs.outputBin};` 80% into authoring the PR.
