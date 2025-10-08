From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zotero{,-beta}: refactor & update
Date: Wed, 08 Oct 2025 10:54:20 +0000
Message-ID: <409474.c3380958744@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474#issuecomment-3380958744
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting the following error ([Full logs](https://pastebin.com/SYcgP6af)):
> 
> ```
> Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed[3] to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.769197) [GFX1-]: Failed[3] to load EGL library: FEATURE_FAILURE_EGL_LOAD_3
> ```

I have the same error log on x86_64-linux,aarch64-linux, though it does not affect the use of zotero-beta.
