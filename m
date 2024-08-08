From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Thu, 08 Aug 2024 11:36:19 +0000
Message-ID: <332957.c2275603513@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2275603513
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`goxlr-utility` should be fine after https://github.com/NixOS/nixpkgs/pull/332757 is merged. Tested with `1.81.0-beta.4`.
