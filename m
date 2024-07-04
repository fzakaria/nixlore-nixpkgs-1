From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.2 -> 1.3.3
Date: Thu, 04 Jul 2024 09:16:20 +0000
Message-ID: <324415.c2208499465@nixpkgs.nixlore.dev>
In-Reply-To: <324415@nixpkgs.nixlore.dev>
References: <324415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324415#issuecomment-2208499465
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that I didn't my laptop with me.

@GaetanLepage Could you help test the image-running functionality? It can be done with the image built in the `tests.image-hello-cowsay`.

```sh
"$(nix-build -A apptainer)/bin/apptainer" exec "$(nix-build apptainer.tests.image-hello-cowsay)" hello
```
