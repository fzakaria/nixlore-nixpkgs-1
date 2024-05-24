From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] havn: init at 0.1.11
Date: Fri, 24 May 2024 13:39:13 +0000
Message-ID: <314290.c2129565614@nixpkgs.nixlore.dev>
In-Reply-To: <314290@nixpkgs.nixlore.dev>
References: <314290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314290#issuecomment-2129565614
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#havn
> tree result/
 result
└──  bin
   └──  havn
```

Tested with:
```
> ./result/bin/havn  www.google.com
═════════════════════════════════════════
|__|  /\  \  / |\ | 142.251.209.36:1-1000
|  | /--\  \/  | \| www.google.com
═════════════════════════════════════════
Other IPs: 2a00:1450:4002:416::2004
2 open, 998 closed, took 4.085s
PORT  DESCRIPTION
80    http
443   https
```
