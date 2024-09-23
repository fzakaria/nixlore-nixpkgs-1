From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_3_3: hotfix for cmake builds
Date: Mon, 23 Sep 2024 16:45:17 +0000
Message-ID: <343991.c2368823585@nixpkgs.nixlore.dev>
In-Reply-To: <343991@nixpkgs.nixlore.dev>
References: <343991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343991#issuecomment-2368823585
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the `aarch64-linux` build of Mumble now. This will rebuild a lot of packages, including a complete stdenv bootstrap for Darwin. Would it be possible to work around further downstream? I guess we expect this would break basically every single package that uses CMake and OpenSSL?

I’m curious why they added these in the first place. CMake‐specific build configuration feels like a step back from `pkg-config`.
