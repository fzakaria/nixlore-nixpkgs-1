From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openldap: test failure on darwin x86_64
Date: Sat, 11 Jan 2025 13:34:05 +0000
Message-ID: <372569.c2585271324@nixpkgs.nixlore.dev>
In-Reply-To: <372569@nixpkgs.nixlore.dev>
References: <372569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372569#issuecomment-2585271324
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test passes when using the default `apple_sdk` (instead of forcing a version, like `apple_sdk-13`). So I guess it can be closed.
