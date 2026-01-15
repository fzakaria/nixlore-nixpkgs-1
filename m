From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhwy: 1.0.7 -> 1.3.0, gcc15: backport aarch64 ICE on vreg split
Date: Thu, 15 Jan 2026 20:52:41 +0000
Message-ID: <320616.c3756819185@nixpkgs.nixlore.dev>
In-Reply-To: <320616@nixpkgs.nixlore.dev>
References: <320616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320616#issuecomment-3756819185
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an outright instruction selector bug. Let's see if i can reproduce and report it using a cross-compiler.
