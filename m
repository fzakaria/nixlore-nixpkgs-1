From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Sun, 23 Mar 2025 14:49:23 +0000
Message-ID: <355486.c2746254938@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2746254938
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you don’t need a nixpkgs toolchain, that’s a pretty common workaround. If you’re using `mkShellNoCC`, you can do the following as well (the SDK is included due to [#371465](https://github.com/NixOS/nixpkgs/issues/371465)).

Thank you for the suggestion. That got me past bazelbuild/bazel#23111, but then landed me at bazelbuild/bazel#21718.
