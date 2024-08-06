From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3*Packages.pymupdf: Runtime import failure in buildEnv
Date: Tue, 06 Aug 2024 02:45:07 +0000
Message-ID: <332384.c2270265834@nixpkgs.nixlore.dev>
In-Reply-To: <332384@nixpkgs.nixlore.dev>
References: <332384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332384#issuecomment-2270265834
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.pymupdf` works, `python3.withPackages (p: [ p.pymupdf ])` doesn't.

Can't say I know why though 🥲
