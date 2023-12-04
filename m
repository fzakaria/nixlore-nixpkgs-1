From: "danteu" <danteu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter-book: Default template build fails
Date: Mon, 04 Dec 2023 12:58:45 +0000
Message-ID: <270728.c1838582994@nixpkgs.nixlore.dev>
In-Reply-To: <270728@nixpkgs.nixlore.dev>
References: <270728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270728#issuecomment-1838582994
X-GitHub-Login: danteu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone else has the same problem: until the package is fixed upstream, you can use an older nixpkgs version:

```
nix-shell -p python311Packages.jupyter-book -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/c63a98dd41bb7fd6e7e32db4eb88fc0e84a81236.tar.gz
```
