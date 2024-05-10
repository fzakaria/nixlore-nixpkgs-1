From: "jdev082" <jdev082@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deja-dup: BackendException: Could not initialize backend: cannot import name Gio, introspection typelib not found
Date: Fri, 10 May 2024 23:17:20 +0000
Message-ID: <310492.c2105373286@nixpkgs.nixlore.dev>
In-Reply-To: <310492@nixpkgs.nixlore.dev>
References: <310492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310492#issuecomment-2105373286
X-GitHub-Login: jdev082
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for reporting. `duplicity` probably needs [#306080 (comment)](https://github.com/NixOS/nixpkgs/pull/306080#issuecomment-2081520383)
> 
> I opened #310514, could you please test it?

The fix works!
