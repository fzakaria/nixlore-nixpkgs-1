From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Wed, 11 Jun 2025 16:03:48 +0000
Message-ID: <412768.c2963387718@nixpkgs.nixlore.dev>
In-Reply-To: <412768@nixpkgs.nixlore.dev>
References: <412768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-2963387718
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` will report successful runs

On the other hand, that's [one PR away](https://github.com/Mic92/nixpkgs-review/pull/397) from changing -- and it should. There are very good reasons to not run the built artifacts in the derivation, most especially when `!stdenv.buildPlatform.canExecute stdenv.hostPlatform`.

Note that the [associated issue](https://github.com/Mic92/nixpkgs-review/issues/77) in `nixpkgs-review` has a 👍🏻 from @Mic92 himself.
