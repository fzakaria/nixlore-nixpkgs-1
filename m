From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_24.12_=E2=86=92_25.03?=
Date: Fri, 04 Apr 2025 07:39:20 +0000
Message-ID: <394082.c2777827451@nixpkgs.nixlore.dev>
In-Reply-To: <394082@nixpkgs.nixlore.dev>
References: <394082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394082#issuecomment-2777827451
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, well I am an idiot that didn’t see that there was a update.sh file. It doesn’t seem to be working for me. From dev shell:

```console
$ pkgs/by-name/ej/ejabberd/update.sh 
New version same as old version, nothing to do.
```

I can probably just do this slowly & manually tho.
