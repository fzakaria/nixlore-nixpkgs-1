From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: init at 1.4.21
Date: Wed, 16 Jul 2025 20:02:15 +0000
Message-ID: <420888.c3080162233@nixpkgs.nixlore.dev>
In-Reply-To: <420888@nixpkgs.nixlore.dev>
References: <420888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420888#issuecomment-3080162233
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
- install -Dm644 m1n1.conf.example $out/share/etc/m1n1.conf
+ install -Dm644 m1n1.conf.example -t $out/share/doc/m1n1/
```

I moved the conf example to docs because I don't think it's customary to install files into `$out/etc`
