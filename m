From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 31 May 2025 05:51:46 +0000
Message-ID: <398998.c2924407405@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-2924407405
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   * [ ]  macOS does not build because it tries to link to proxy apis that were introduced in macOS 14, but it attempts to build against the sdk for macOS 11, so we need to bump the macos sdk requirement to version 14 somehow.

This was hopefully fixed by adding `apple-sdk_14` to `buildInputs`. I'll try to build it on macOS tomorrow.
