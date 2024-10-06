From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot_fts_xapian: 1.7.14 -> 1.7.15
Date: Sun, 06 Oct 2024 20:03:00 +0000
Message-ID: <346867.r2350593493@nixpkgs.nixlore.dev>
In-Reply-To: <346867@nixpkgs.nixlore.dev>
References: <346867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346867#pullrequestreview-2350593493
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
trying https://github.com/grosjo/fts-xapian/archive/1.7.15.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 37479    0 37479    0     0  59949      0 --:--:-- --:--:-- --:--:--  817k
unpacking source archive /build/1.7.15.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/hr6v17iyhqsxj9j4q5b78kckn0i77286-source.drv':
         specified: sha256-AnuSfTsunNbmvDwTK63FRy6hIxXDwmXugf52yh/qb4s=
            got:    sha256-OTPfMnPEs88amp82aTODYv0nQZeAMx8Mlgs6fcXx44c=
error: 1 dependencies of derivation '/nix/store/v0jxhwsznjiggsqjyf2lx3k9nvpd2v2h-dovecot-fts-xapian-1.7.15.drv' failed to build
```
