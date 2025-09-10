From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pysaml2
Date: Wed, 10 Sep 2025 13:30:55 +0000
Message-ID: <367976.c3274998101@nixpkgs.nixlore.dev>
In-Reply-To: <367976@nixpkgs.nixlore.dev>
References: <367976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367976#issuecomment-3274998101
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue seems to be fixed, closing.

```shellsession
$ nix build nixpkgs#python312Packages.pysaml2 --print-out-paths
/nix/store/gk8q93zgnpyw5f40bpfn4i6q7g7l5i02-python3.12-pysaml2-7.5.2
```
