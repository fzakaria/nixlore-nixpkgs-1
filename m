From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Mon, 04 Nov 2024 09:02:08 +0000
Message-ID: <323256.c2454147436@nixpkgs.nixlore.dev>
In-Reply-To: <323256@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#issuecomment-2454147436
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alerque there are multiple issues that cause this to not work. I tried to fix some of them myself, but I encountered further issues. Could you please rebase your Nixpkgs fork, and debug the build of it here? My best attempt at fixing the Nixpkgs build encountered:

```
sile> /nix/store/rw1sbc7ya3abg2p2fbkpmijzn6ylna9d-curl-8.10.1-bin/bin/curl -fsSL https://software.sil.org/downloads/r/gentium/GentiumPlus-5.000.zip -o .sources/GentiumPlus-5.000.zip
sile> curl: (6) Could not resolve host: software.sil.org
```

My attempt (draft): https://github.com/NixOS/nixpkgs/pull/353607
