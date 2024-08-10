From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: botan3
Date: Sat, 10 Aug 2024 14:18:13 +0000
Message-ID: <333114.c2282024072@nixpkgs.nixlore.dev>
In-Reply-To: <333114@nixpkgs.nixlore.dev>
References: <333114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333114#issuecomment-2282024072
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in the log looks like an issue with the `libcxx`. It might be worthwhile to investigate how the `libcxx` differs between the linux clang stdenv and darwin. Is there maybe an invalid version declared somewhere?
