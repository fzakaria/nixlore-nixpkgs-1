From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: graalvm-ce 22.0.0 fails to build on x86_64-darwin
Date: Tue, 26 Mar 2024 15:01:48 +0000
Message-ID: <299170.c2020675002@nixpkgs.nixlore.dev>
In-Reply-To: <299170@nixpkgs.nixlore.dev>
References: <299170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299170#issuecomment-2020675002
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there is a missing define somewhere, but I am not sure what it is missing.

Fixed it by using the `darwin.apple_sdk_11_0.stdenv.cc`, now the PR is open for review.
