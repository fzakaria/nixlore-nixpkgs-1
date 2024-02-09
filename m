From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Fri, 09 Feb 2024 09:13:59 +0000
Message-ID: <286948.c1935572202@nixpkgs.nixlore.dev>
In-Reply-To: <286948@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#issuecomment-1935572202
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela I switched to using `src.rev` for `--jaxlib_git_hash`.
Everything still builds fine.
