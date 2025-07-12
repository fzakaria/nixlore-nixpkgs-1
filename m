From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 13:26:09 +0000
Message-ID: <424558.c3065410761@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065410761
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess my thought process here comes down to the idea that `lib.getExe` is a kind of coercion function, from a "package" to an "executable", and in dynamically typed languages, I expect coercion functions to be safe to use even when they weren't actually necessary. In python, for example, if you call `int()` on something that's already an int, no harm is done, allowing it to be used for normalization-like purposes when working with data of unknown type.
