From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Thu, 19 Jun 2025 09:53:37 +0000
Message-ID: <416177.r2942342495@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#pullrequestreview-2942342495
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

As `deno` is not building on `x86_64-darwin` on `master`, let's merge this PR and deal with `gleam` afterwards.

Nit (for next time): Try to keep comments out of Nix strings. It allows changing them without leading to useless rebuilds.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
