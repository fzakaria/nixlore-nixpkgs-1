From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: localstack 3.2.0
Date: Thu, 25 Apr 2024 23:47:37 +0000
Message-ID: <306848.c2078347661@nixpkgs.nixlore.dev>
In-Reply-To: <306848@nixpkgs.nixlore.dev>
References: <306848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306848#issuecomment-2078347661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version requires too many dependencies to package up in a reasonable time frame and even includes circular ones.

https://github.com/NixOS/nixpkgs/pull/306878 contains a revert to 3.0.0 which builds for me and shows the usage. Can you take a look if that works for you?
