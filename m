From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add zh-TW locale
Date: Wed, 16 Oct 2024 11:25:34 +0000
Message-ID: <344294.c2416524210@nixpkgs.nixlore.dev>
In-Reply-To: <344294@nixpkgs.nixlore.dev>
References: <344294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344294#issuecomment-2416524210
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And how much space would zh-TW locale take? Most of the previous locales were basically by a single user's PR.

111.691 MiB total added on, which includes both the extra space from unwrapped and the wrapped derivations:

#### default libreoffice-fresh
`$ du -Ls /nix/store/zi4nivfr10s75gyz2xx2b7bad4g3dh8c-libreoffice-24.2.5.2-wrapped`
**425388**	/nix/store/zi4nivfr10s75gyz2xx2b7bad4g3dh8c-libreoffice-24.2.5.2-wrapped
`$ du -Ls /nix/store/9vn3ls2j1gzfqbldl5iyasl2kxm7xwvs-libreoffice-24.2.5.2`
**1353060**	/nix/store/9vn3ls2j1gzfqbldl5iyasl2kxm7xwvs-libreoffice-24.2.5.2

#### adding zh-TW locale to default langs
`$ du -Ls /nix/store/b4v39z0b7qq4520a1ajwbamngs2xrkp2-libreoffice-24.2.5.2-wrapped`
**434036**	/nix/store/b4v39z0b7qq4520a1ajwbamngs2xrkp2-libreoffice-24.2.5.2-wrapped
`$ du -Ls /nix/store/gwb0d8vkgl3llmsvcyk3s63z27ydri77-libreoffice-24.2.5.2`
**1458784**	/nix/store/gwb0d8vkgl3llmsvcyk3s63z27ydri77-libreoffice-24.2.5.2
