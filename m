From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use finalAttrs and fix version overriding
Date: Mon, 21 Apr 2025 09:24:29 +0000
Message-ID: <400457.r2780900762@nixpkgs.nixlore.dev>
In-Reply-To: <400457@nixpkgs.nixlore.dev>
References: <400457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400457#pullrequestreview-2780900762
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why a fixed point function is being used as opposed to simply adding a `version` argument to the package. I don't even understand how this would actually be used to change the version. A package argument could be changed with `override` or `callPackage`; how would this be used?
