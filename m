From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: take header and footer on CLI
Date: Sat, 25 Nov 2023 16:11:31 +0000
Message-ID: <269905.c1826368210@nixpkgs.nixlore.dev>
In-Reply-To: <269905@nixpkgs.nixlore.dev>
References: <269905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269905#issuecomment-1826368210
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pennae I should have mentioned that I used `pyright`, it intentionally errors on those kind of usages apparently: https://microsoft.github.io/pyright/#/import-statements?id=unsupported-loader-side-effects

okay, we'd deem that error out of scope for now then. future PRs that also add pyright checking would be a better place to take care of those.
