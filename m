From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-suite: update outdated hash
Date: Thu, 16 May 2024 20:56:54 +0000
Message-ID: <312299.c2116163869@nixpkgs.nixlore.dev>
In-Reply-To: <312299@nixpkgs.nixlore.dev>
References: <312299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312299#issuecomment-2116163869
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep the sha512 - that is what the upstream uses, so it is very easy to verify - see the script on line 21:

```
curl -Lfs https://github.com/trezor/trezor-suite/releases/latest/download/latest-linux{-arm64,}.yml | grep ^sha512 | sed 's/: /-/'
```
