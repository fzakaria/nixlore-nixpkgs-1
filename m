From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xclicker: init at 1.5.0
Date: Tue, 21 Nov 2023 22:18:02 +0000
Message-ID: <269031.r1743245207@nixpkgs.nixlore.dev>
In-Reply-To: <269031@nixpkgs.nixlore.dev>
References: <269031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269031#pullrequestreview-1743245207
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed

##### Comments

I do get the following crash when clicking the `settings` button:

```
❯ ./result/bin/xclicker

(xclicker:318346): Gtk-WARNING **: 23:17:06.251: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
*** buffer overflow detected ***: terminated
zsh: IOT instruction (core dumped)  ./result/bin/xclicker
```

Apart from that, it seems to work well.

Reviewed-by: mrcjkb <mrcjkb@users.noreply.github.com>
