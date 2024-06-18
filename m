From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Tue, 18 Jun 2024 12:44:52 +0000
Message-ID: <320528.c2176013955@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2176013955
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also not just added new packages but also increased derivation count on existing ones i.e. importing Cargo.lock in buildRustPackage.

cc @Ericson2314 since I [know](https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1617371768) you're interested in improving this
