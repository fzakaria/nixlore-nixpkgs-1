From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.streamlit
Date: Tue, 02 Jul 2024 14:24:29 +0000
Message-ID: <323727.c2203363604@nixpkgs.nixlore.dev>
In-Reply-To: <323727@nixpkgs.nixlore.dev>
References: <323727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323727#issuecomment-2203363604
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a `streamlit` problem but an `ipython-genutils` one.
Fortunately, [staging-next ](https://github.com/NixOS/nixpkgs/pull/322145)now includes a 3.12 compatible version, so it will reach unstable in less than a few weeks.
