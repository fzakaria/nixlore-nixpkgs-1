From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] palemoon-bin: 33.4.0.1 -> 33.4.1
Date: Sun, 10 Nov 2024 21:35:57 +0000
Message-ID: <354583.c2466936888@nixpkgs.nixlore.dev>
In-Reply-To: <354583@nixpkgs.nixlore.dev>
References: <354583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354583#issuecomment-2466936888
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built both variants via

```sh
nix-build --no-out-link -E 'with import ./nixpkgs {}; { gtk3 = palemoon-bin; gtk2 = palemoon-bin.override { withGTK3 = false; }; }'
```

within the review env, and tested that both launch.
