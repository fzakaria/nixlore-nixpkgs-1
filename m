From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ociTools.buildContainer erroring with "path [foo] is not in the Nix store"
Date: Mon, 03 Jun 2024 12:37:36 +0000
Message-ID: <316652.c2145098842@nixpkgs.nixlore.dev>
In-Reply-To: <316652@nixpkgs.nixlore.dev>
References: <316652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316652#issuecomment-2145098842
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the samples (`tests.trivial-builders.references.samples`) of the test case `tests.trivial-builders.references` doesn't cover `lib.getExe`-related use cases. The error appears as soon as such a sample is added.
