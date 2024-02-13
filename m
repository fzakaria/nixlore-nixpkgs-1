From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Tue, 13 Feb 2024 18:05:29 +0000
Message-ID: <287629.c1942118712@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1942118712
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively could you run `which` in your shell, to check whether your `Path` already contains the `file` and `strings` programs.
> 
> ```
> $ which which
> which: shell built-in command
> $ which file
> file not found
> $ which strings
> strings not found
> ```

In my Nix environment I get:
```
sh-5.2$ whereis which
which: /nix/store/jcl3vbw452n4mwk3winb5i1fz93lxnq2-system-path/bin/which
sh-5.2$ whereis file
file: /nix/store/jcl3vbw452n4mwk3winb5i1fz93lxnq2-system-path/bin/file
sh-5.2$ whereis strings
strings: /nix/store/9bp4vamjk0z1vwa0p3wj05gwcdqdg0sy-home-manager-path/bin/strings
```
