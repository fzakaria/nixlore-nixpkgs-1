From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp2il: init at 2022.1.0-pre-release.19
Date: Thu, 08 May 2025 14:56:00 +0000
Message-ID: <367555.c2863351488@nixpkgs.nixlore.dev>
In-Reply-To: <367555@nixpkgs.nixlore.dev>
References: <367555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367555#issuecomment-2863351488
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package failed to build on my `aarch64-darwin` machine

Fixed the build on darwin, but it can still crash at runtime when you try to do something that needs capstone, because `buildDotnetModule`'s `runtimeDeps` doesn't work there.
