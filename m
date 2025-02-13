From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: move to by-name
Date: Thu, 13 Feb 2025 17:04:32 +0000
Message-ID: <381668.c2657231016@nixpkgs.nixlore.dev>
In-Reply-To: <381668@nixpkgs.nixlore.dev>
References: <381668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381668#issuecomment-2657231016
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The 2nd and the 3rd commits also have a downside: it seems that moving to aliases will make the dependency packages (`tectonic-unwrapped` and `biber-for-tectonic`) invisible to consumers; [they no longer show up in hydra evals](https://github.com/NixOS/nixpkgs/actions/runs/13302608858/attempts/1#summary-37146864727), so probably also not on search.nixos.org.

But the aliases should still have these attributes, so they will become invisible only if someone explicitly disables aliases no?
