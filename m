From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_intiface-central_v2.6.4_=E2=86=92_v2.6.5?=
Date: Tue, 04 Feb 2025 14:23:26 +0000
Message-ID: <379327.c2634117776@nixpkgs.nixlore.dev>
In-Reply-To: <379327@nixpkgs.nixlore.dev>
References: <379327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379327#issuecomment-2634117776
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CalebOWolf please make sure to tag the correct maintainers.
```
nix eval --impure --expr 'with import <nixpkgs> {}; map (m: m.github) intiface-central.meta.maintainers'
[ "999eagle" ]
```
@999eagle
