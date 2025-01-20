From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.acme is very flaky
Date: Mon, 20 Jan 2025 06:28:01 +0000
Message-ID: <374792.c2601471677@nixpkgs.nixlore.dev>
In-Reply-To: <374792@nixpkgs.nixlore.dev>
References: <374792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2601471677
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Review history and ongoing build failures for patterns (it tends to be something different each time)

Here it's unfortunate that nix/Hydra rewrites the log on retry, so I don't think we can gather very many logs of past failures.
