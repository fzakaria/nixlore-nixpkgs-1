From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openal-soft: 1.24.2 -> 1.24.3, modernize
Date: Mon, 02 Jun 2025 18:35:09 +0000
Message-ID: <413216.c2931980043@nixpkgs.nixlore.dev>
In-Reply-To: <413216@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216#issuecomment-2931980043
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build -A pkgsCross.armv7l-hf-multiplatform.openalSoft
/nix/store/0c4cwk05zab15gj046sp6bzfwmav1knr-openal-soft-armv7l-unknown-linux-gnueabihf-1.24.3
$ nix path-info -r ./result | grep -v armv7l
/nix/store/4fh3zq8z9v4mmvrnvdz3h42rsch5al7s-publicsuffix-list-0-unstable-2025-03-12
```

 with https://github.com/NixOS/nixpkgs/pull/413319 .
