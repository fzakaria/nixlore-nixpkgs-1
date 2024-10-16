From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: symlink derper to the out/bin path
Date: Wed, 16 Oct 2024 05:42:16 +0000
Message-ID: <348749.c2415783045@nixpkgs.nixlore.dev>
In-Reply-To: <348749@nixpkgs.nixlore.dev>
References: <348749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348749#issuecomment-2415783045
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

feeling  the current process for installing derper introduces unnecessary friction to the typical NixOS experience. Here's how it plays out:

1. visit the NixOS options search website and look for derper.
2. see that derper is included in tailscale, great!
3. install tailscale, but derper isn't available as expected.
4. After checking the nixpkgs definitions, find that while derper is indeed defined, it's in a subpackage and isn’t installed by default.
5.  have to reinstall it using tailscale.derper.

Steps 4 and 5 feel like unnecessary complications. Ideally the user path would avoid these extra steps.
