From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: avoid dependency on upstream deb
Date: Sat, 14 Jun 2025 09:46:13 +0000
Message-ID: <414779.c2972560553@nixpkgs.nixlore.dev>
In-Reply-To: <414779@nixpkgs.nixlore.dev>
References: <414779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414779#issuecomment-2972560553
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sdkjs build seems OK on x86 but not on ofborg's aarch64:

```
       > Running "closure-compiler:js" (closure-compiler) task
       > >> grunt-google-closure-compiler: Process spawn error. Is java in the path?
       > >> spawn java ENOENT
       > Warning: Compilation error Use --force to continue.
```

looks potentially legitimate, need to check

Edit: indeed, now fixed
