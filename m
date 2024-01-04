From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Thu, 04 Jan 2024 04:23:02 +0000
Message-ID: <277994.c1876291525@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-1876291525
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` and attr name are packaging abstractions, repo name is whatever upstream decided to name them; we should not couple these.

If there's a typing error, it will fail at buildtime anyway.

And I do find [61 examples of the objectively worse `repo = finalAttrs.pname`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22repo%20%3D%20finalAttrs.pname%22&type=code).
