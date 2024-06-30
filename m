From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules: improve cross-compilation support
Date: Sun, 30 Jun 2024 11:36:33 +0000
Message-ID: <270242.c2198531800@nixpkgs.nixlore.dev>
In-Reply-To: <270242@nixpkgs.nixlore.dev>
References: <270242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270242#issuecomment-2198531800
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably due to unpatched shebang in the store:

```
$ head -n1 /nix/store/m15q42klamlbf7czyk1bscjfnwsjr2ay-ruby3.1-pygments.rb-2.4.0/lib/ruby/gems/3.1.0/gems/pygments.rb-2.4.0/lib/pygments/mentos.py
#!/usr/bin/env python3
```
