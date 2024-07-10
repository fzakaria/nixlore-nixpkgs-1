From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 08:36:38 +0000
Message-ID: <325996.c2219902014@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2219902014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strace can attach to any process that's running already, if you have sufficient permissions
```bash
sudo strace -p "$(pidof knotd)"
```
