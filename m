From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: use --set instead of --prefix
Date: Tue, 25 Feb 2025 09:33:30 +0000
Message-ID: <384080.r2640309703@nixpkgs.nixlore.dev>
In-Reply-To: <384080@nixpkgs.nixlore.dev>
References: <384080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384080#pullrequestreview-2640309703
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don’t know if we need to split into several commits, but in any case this works! Tested on x86-linux and aarch64-darwin, rendered a qmd to html and a tpyst to pdf.

Reviewed-by: b-rodrigues <b-rodrigues@users.noreply.github.com>
