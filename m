From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Fri, 25 Oct 2024 12:28:55 +0000
Message-ID: <350909.c2437652664@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2437652664
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to clarify the current situation of `graalvm-ce` in `darwin`: it mostly exists to build packages inside `nixpkgs`, we don't explicit support usage of it outside with e.g.: `buildGraalvmNativeImage` functions.

> I think this should be somehow incorporated into graalvm-ce formula itself.

If you want to do so feel free. We probably want to wrap `native-image` binary with those flags.
