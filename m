From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu 2.4 segfaults on Darwin
Date: Sun, 27 Sep 2026 04:16:33 +0000
Message-ID: <329073.c5852555787@nixpkgs.nixlore.dev>
In-Reply-To: <329073@nixpkgs.nixlore.dev>
References: <329073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329073#issuecomment-5852555787
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine in current macOS:

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.8`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8+1`
```

```
$ ncdu --version
ncdu 2.9.2
```
