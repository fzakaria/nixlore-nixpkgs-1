From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: fix broken source downloads
Date: Thu, 27 Jun 2024 15:52:20 +0000
Message-ID: <277158.c2195079530@nixpkgs.nixlore.dev>
In-Reply-To: <277158@nixpkgs.nixlore.dev>
References: <277158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277158#issuecomment-2195079530
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this PR needed nowadays in 2024?

Because `ofborg` currently still wants to use `22.05`. See https://github.com/NixOS/ofborg/blob/released/flake.nix#L4 and https://github.com/NixOS/ofborg/issues/670.
