From: "mnpqraven" <mnpqraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nss-cacert fails to build with extra cert
Date: Mon, 04 Aug 2025 09:53:19 +0000
Message-ID: <309623.c3149886338@nixpkgs.nixlore.dev>
In-Reply-To: <309623@nixpkgs.nixlore.dev>
References: <309623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309623#issuecomment-3149886338
X-GitHub-Login: mnpqraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even the [example snippet](https://search.nixos.org/options?channel=unstable&show=security.pki.certificateFiles&from=0&size=50&sort=relevance&type=packages&query=certificatefiles) wouldn't work. Here i'm manually copying a cert with `sudo cp` into the folder and applying said config
```
  security.pki.certificateFiles = [
    "${pkgs.cacert}/etc/ssl/certs/rootCA.crt"
  ];

```
