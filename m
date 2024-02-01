From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: patch for libxml2.12
Date: Thu, 01 Feb 2024 10:47:13 +0000
Message-ID: <283175.c1921034188@nixpkgs.nixlore.dev>
In-Reply-To: <283175@nixpkgs.nixlore.dev>
References: <283175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283175#issuecomment-1921034188
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks like php unwrapped, not the soap extension:

```
building '/nix/store/2wb3binp3dhsil6b4s60sckk2gh1gsp5-php-soap-8.1.27.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/lijw0wmj09s6v23l4v927aqq7r98xvf1-php-8.1.27.tar.bz2
source root is php-8.1.27
setting SOURCE_DATE_EPOCH to timestamp 1703018155 of file php-8.1.27/win32/wsyslog.c
Running phase: patchPhase
Running phase: genfiles
```
