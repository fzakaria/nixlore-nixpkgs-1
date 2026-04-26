From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `patchShebangs` should error when unable to patch a shebang
Date: Sun, 26 Apr 2026 10:17:21 +0000
Message-ID: <289101.c4321802545@nixpkgs.nixlore.dev>
In-Reply-To: <289101@nixpkgs.nixlore.dev>
References: <289101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289101#issuecomment-4321802545
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in general i think this discussion is very similar to the [`substititute* --replace-fail` issue](https://github.com/NixOS/nixpkgs/issues/248565) and a `--replace-fail` variant for transition might be an option for `patchShebangs`. however the substitute function always have been used deliberately and unintended consequences were much easier to detect than a couple of unwanted dependencies. maybe this could be mitigated using `disallowedReferences`.

also kind of related: [setting strictDeps by default](https://github.com/NixOS/nixpkgs/issues/178468)
