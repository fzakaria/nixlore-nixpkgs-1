From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loading "libpcsclite_real.so.1" failed: Seems to affect sudo and polkit in GNome
Date: Mon, 13 May 2024 08:54:20 +0000
Message-ID: <309158.c2107014040@nixpkgs.nixlore.dev>
In-Reply-To: <309158@nixpkgs.nixlore.dev>
References: <309158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309158#issuecomment-2107014040
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting the same error when using the `pcsc-safenet` PKCS#11 provider in OpenVPN:
```
mei 13 08:18:51 laptop openvpn[4428]: loading "libpcsclite_real.so.1" failed: libpcsclite_real.so.1: cannot open shared object file: No such file or directory
```
_Edit: just saw the merged PR. Will test that and report back here._
