From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: typst-lsp
Date: Fri, 15 Dec 2023 14:17:05 +0000
Message-ID: <273835.c1857956998@nixpkgs.nixlore.dev>
In-Reply-To: <273835@nixpkgs.nixlore.dev>
References: <273835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273835#issuecomment-1857956998
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fix might help: [ipetkov/crane#481](https://github.com/ipetkov/crane/pull/481)

From what I understood, we need to wait for the nixpkgs-rust people to patch `buildRustPackage` in a similar fashion.
