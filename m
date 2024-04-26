From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Fri, 26 Apr 2024 00:07:16 +0000
Message-ID: <284161.r2023797226@nixpkgs.nixlore.dev>
In-Reply-To: <284161@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#pullrequestreview-2023797226
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a useful addition, just hoping we can make this as generic as possible since a lot of programs are picky about argument order; I think being able to add arguments before and after the existing args is sufficient for most applications.

Alternatively, perhaps it's best to just allow replacing all args since it makes the final command easier to introspect from Nix. We could have `replaceArgs` of type `null` or `listOf string`.
