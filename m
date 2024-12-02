From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kotlin compiler can't find "class roots" when compiling with `gradle` and `jdk23` via `javaToolchains`
Date: Mon, 02 Dec 2024 15:29:39 +0000
Message-ID: <360954.c2511853652@nixpkgs.nixlore.dev>
In-Reply-To: <360954@nixpkgs.nixlore.dev>
References: <360954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360954#issuecomment-2511853652
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way of describing the issue would be that for `temurin-bin-23` the root of the Nix package is the same as the `JAVA_HOME`, but for `jdk23` the `JAVA_HOME` is the `lib/openjdk` subdirectory of the Nix package.
