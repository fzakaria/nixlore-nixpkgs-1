From: "benwis" <benwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.2 -> 0.2.5
Date: Tue, 05 Dec 2023 19:44:24 +0000
Message-ID: <272218.c1841506858@nixpkgs.nixlore.dev>
In-Reply-To: <272218@nixpkgs.nixlore.dev>
References: <272218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272218#issuecomment-1841506858
X-GitHub-Login: benwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They seem to be using `rusttls` instead of `native-tls` now, so the `openssl` dependency can be dropped?

Yes, we have eliminated openssl, so that should work
