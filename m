From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: web-eid-app: can not sign with Estonian ID card
Date: Tue, 02 Apr 2024 08:15:17 +0000
Message-ID: <300435.c2031358574@nixpkgs.nixlore.dev>
In-Reply-To: <300435@nixpkgs.nixlore.dev>
References: <300435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300435#issuecomment-2031358574
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: this workaround is not necessary any more according to <https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-2031506760>

# Addendum

The lines
```sh
mkdir -p ~/.mozilla/native-messaging-hosts/
cd ~/.mozilla/native-messaging-hosts/
ls -s "$(dirname $(dirname $(realpath $(which web-eid))))/lib/mozilla/native-messaging-hosts/eu.webeid.json" .
```
are a workaround until #281710 is fixed.
