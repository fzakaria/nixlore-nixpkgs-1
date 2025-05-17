From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix patch compiler errors
Date: Sat, 17 May 2025 14:33:32 +0000
Message-ID: <407740.c2888430566@nixpkgs.nixlore.dev>
In-Reply-To: <407740@nixpkgs.nixlore.dev>
References: <407740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407740#issuecomment-2888430566
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 👀 This patch is [generated](https://github.com/MarcelCoding/nixpkgs/blob/7128c9546c02dbfa25f40a686c4fb489987c4f6a/pkgs/by-name/ev/evolution-ews/package.nix#L83), I wonder if we should fix the generator instead (cc [e50f76c](https://github.com/NixOS/nixpkgs/commit/e50f76c7d09667f255cf64590e4e0acdb7ecf4d2) @jtojnar)

Definitely. And since this causes a compilation error, the original patch could never work, which suggests to me that it wasn't compile-tested. Please do tests in the future.
