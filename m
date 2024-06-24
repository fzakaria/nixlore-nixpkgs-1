From: "kallisti-dev" <kallisti-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blightmud: support aarch64-darwin
Date: Mon, 24 Jun 2024 17:34:28 +0000
Message-ID: <321605.c2187077188@nixpkgs.nixlore.dev>
In-Reply-To: <321605@nixpkgs.nixlore.dev>
References: <321605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321605#issuecomment-2187077188
X-GitHub-Login: kallisti-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @erratic-pattern Should be working now, could you please test it?
> 
> ```
> nix run 'nixpkgs#nixpkgs-review' -- pr --print-result 321727
> blightmud
> ```
> 
> or if you don't have `nixpkgs` checked out:
> 
> ```
> nix run "github:matteo-pacini/nixpkgs?ref=blightmud-fix#blightmud"
> ```

Hey @matteo-pacini this worked for me. Thanks for the fix!
