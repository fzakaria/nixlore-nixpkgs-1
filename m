From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: superfluous use of `pname`
Date: Sat, 13 Jul 2024 00:35:26 +0000
Message-ID: <277994.c2226580210@nixpkgs.nixlore.dev>
In-Reply-To: <277994@nixpkgs.nixlore.dev>
References: <277994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277994#issuecomment-2226580210
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do find [61 examples of the objectively worse `repo = finalAttrs.pname`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22repo%20%3D%20finalAttrs.pname%22&type=code).

Decided to finally fix them, in #326683.
