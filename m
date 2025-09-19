From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Remove old / unused JDK derivations
Date: Fri, 19 Sep 2025 23:06:41 +0000
Message-ID: <313208.c3314130074@nixpkgs.nixlore.dev>
In-Reply-To: <313208@nixpkgs.nixlore.dev>
References: <313208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313208#issuecomment-3314130074
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the perspective of getting newer JDKs (e.g. 25) including in Nixpkgs sooner, I prioritized

* openjdk -- the upstream Open Source,  reference build for JDK
* temurin-bin -- popular Open Source pre-built distribution which Nixpkgs uses to bootstrap OpenJDK
* zulu -- popular Open Source pre-built distribution with JavaFX. On Darwin, Nixpkgs aliases `jdk` to `zulu`
* graalvm-ce -- Open Source "community edition" of GraalVM that provides the `native-image` compiler
* graalvm-oracle -- non-free GraalVM, but provides binaries during Early Access


From https://github.com/NixOS/nixpkgs/issues/430389#issuecomment-3304698501
