From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zathura: Doesn't open pdf files.
Date: Fri, 16 May 2025 02:27:37 +0000
Message-ID: <406988.c2885474118@nixpkgs.nixlore.dev>
In-Reply-To: <406988@nixpkgs.nixlore.dev>
References: <406988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406988#issuecomment-2885474118
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this issue on my end when building and running Zathura from latest nixpkgs master as of writing (8309e9e8d6106d18a7f00953faf835afa3318573)

```shellsession
zathura 0.5.11
girara 0.4.5 (runtime: 0.4.5)
(plugin) ps (0.2.8) (/nix/store/d5d956sdskbqwkrh6adx44fy6n69gsly-zathura-with-plugins-0.5.11/lib/zathura/libps.so)
(plugin) cb (0.1.11) (/nix/store/d5d956sdskbqwkrh6adx44fy6n69gsly-zathura-with-plugins-0.5.11/lib/zathura/libcb.so)
(plugin) djvu (0.2.10) (/nix/store/d5d956sdskbqwkrh6adx44fy6n69gsly-zathura-with-plugins-0.5.11/lib/zathura/libdjvu.so)
(plugin) pdf-mupdf (0.4.4) (/nix/store/d5d956sdskbqwkrh6adx44fy6n69gsly-zathura-with-plugins-0.5.11/lib/zathura/libpdf-mupdf.so)
```

Can you run `zathura --version` and paste its results here. Zathura displays which plugins are loaded/available. Otherwise, this may be a case of needing to update your nixpkgs channel and rebuild.
