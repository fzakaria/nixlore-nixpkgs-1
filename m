From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: use nixpkgs zlib, fix darwin
Date: Tue, 24 Dec 2024 23:12:39 +0000
Message-ID: <367981.c2561485182@nixpkgs.nixlore.dev>
In-Reply-To: <367981@nixpkgs.nixlore.dev>
References: <367981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367981#issuecomment-2561485182
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv on Darwin includes a default SDK now.

> Darwin needs an SDK to build software. The SDK provides a default set of frameworks and libraries to build software, most of which are specific to Darwin. There are multiple versions of the SDK packages in Nixpkgs, but one is included by default in the stdenv. Usually, you don’t have to change or pick a different SDK. When in doubt, use the default.

https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md
