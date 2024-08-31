From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-info: fix build
Date: Sat, 31 Aug 2024 15:19:16 +0000
Message-ID: <338155.c2322929855@nixpkgs.nixlore.dev>
In-Reply-To: <338155@nixpkgs.nixlore.dev>
References: <338155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338155#issuecomment-2322929855
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The RUSTFLAGS version didn't work?

Either this or I am to stupid to set it in the right place... 😇

Edit: I gave it another shot and put the `RUSTFLAGS` and `env.RUSTFLAGS` exactly in the same place where I had the `postPatch`, but in both cases it fails and I cant find the `RUSTFLAGS` in `nix log <the failed drv>`
