From: "jarrettpettigrew" <jarrettpettigrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Mon, 14 Apr 2025 18:12:10 +0000
Message-ID: <393512.c2802519964@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#issuecomment-2802519964
X-GitHub-Login: jarrettpettigrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm not mistaken, emacs-macport package doesn't expose `emacs` and `emacsclient` to bin output. Can this be implemented in this PR as well? It's useful for setting up emacs-daemon on Darwin.

I don’t think this is entirely accurate. I use `emacsclient` on the command line all the time and debug my config with `emacs` as needed while using the emacs-macport package.
