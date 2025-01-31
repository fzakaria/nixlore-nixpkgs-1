From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-hall: fix cross build
Date: Fri, 31 Jan 2025 14:40:28 +0000
Message-ID: <377762.c2627512282@nixpkgs.nixlore.dev>
In-Reply-To: <377762@nixpkgs.nixlore.dev>
References: <377762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377762#issuecomment-2627512282
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For guile (3.0) cross-compiling I have locally:
```
preBuild = ''
  touch -d "1 days ago" libguile/scmconfig.h
'';
```
I don't remember whether it really worked. And it is a bit of a hack anyway.
