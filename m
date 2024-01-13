From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seq66: fix build against `gcc-13`
Date: Sat, 13 Jan 2024 20:01:51 +0000
Message-ID: <280768.r1820090397@nixpkgs.nixlore.dev>
In-Reply-To: <280768@nixpkgs.nixlore.dev>
References: <280768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280768#pullrequestreview-1820090397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds but segfaults when trying to run:
```console
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    723867 IOT instruction (core dumped)  ./result/bin/qseq66
```
