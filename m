From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-3ds: init at 0.1.3
Date: Wed, 19 Feb 2025 06:05:39 +0000
Message-ID: <367583.c2667588486@nixpkgs.nixlore.dev>
In-Reply-To: <367583@nixpkgs.nixlore.dev>
References: <367583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367583#issuecomment-2667588486
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. As in, your cargo version got replaced by `cargo-3ds-0.1.3`? That seems to me like a bug in the nix-env upgrade mechanism which decided that `cargo-*` (`*` stands for anything) is a version of a package `cargo` and since there was `cargo-3ds-0.1.3` with `3*` at the start of the "version" number which 3 which is higher than `1`, upgraded to it. Interesting. But maybe you should make a separate issue to track it? I do not think we can resolve it in this PR comments section.
