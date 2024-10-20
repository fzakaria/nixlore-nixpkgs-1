From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: fix cross-compilation for Darwin
Date: Sun, 20 Oct 2024 22:33:04 +0000
Message-ID: <346954.c2425262333@nixpkgs.nixlore.dev>
In-Reply-To: <346954@nixpkgs.nixlore.dev>
References: <346954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346954#issuecomment-2425262333
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also needs investigating to see whether any of those older versions of Boost still need the `default-toolset` replacement to use clang on Darwin.
