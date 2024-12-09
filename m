From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Mon, 09 Dec 2024 02:57:18 +0000
Message-ID: <354253.c2526700827@nixpkgs.nixlore.dev>
In-Reply-To: <354253@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#issuecomment-2526700827
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only bug I noticed is when closing window with "Don't Save", the program freezes and there is a segmentation fault. Asking others if they have the same problem.

```
[925320:1209/105735.109925:ERROR:browser_main_loop.cc(279)] GLib-GObject: ../gobject/gsignal.c:2684: instance '0xc34034b2680' has no handler with id '2159'
Segmentation fault (core dumped)
```
