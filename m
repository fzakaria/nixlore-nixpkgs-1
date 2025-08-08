From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.27.2 -> 0.28.2
Date: Fri, 08 Aug 2025 07:46:48 +0000
Message-ID: <423375.c3166892247@nixpkgs.nixlore.dev>
In-Reply-To: <423375@nixpkgs.nixlore.dev>
References: <423375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423375#issuecomment-3166892247
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/denoland/deno/blob/main/cli/tools/bundle/esbuild.rs#L21

deno hard coded that it wants esbuild v0.25.5 and it throws an error because a version mismatch

https://github.com/user-attachments/assets/c9ce6215-3330-40e5-887c-88fc1e595f4b

All these packages depends on `deno`: `era`, `gleam`, `quarto`, `windmill`, `silverbullet`, ...
And `rstudio` series depends on `quarto`.

It's not an error of esbuild, ping deno maintainers @06kellyjac @ofalvai for a fix.
