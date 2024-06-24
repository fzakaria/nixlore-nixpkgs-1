From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abcl: fix visibility of CLASSPATH
Date: Mon, 24 Jun 2024 23:54:12 +0000
Message-ID: <321645.c2187649828@nixpkgs.nixlore.dev>
In-Reply-To: <321645@nixpkgs.nixlore.dev>
References: <321645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321645#issuecomment-2187649828
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw for future reference, if you're ever interested in upping ABCL's heap for packages like 3d-math you can use this env:

```
        _JAVA_OPTIONS="-Xmx4g";
```

Not relevant here but useful to know as it'll probably come up at some point
